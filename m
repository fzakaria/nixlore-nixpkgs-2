From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggested Ceph package improvements
Date: Fri, 29 Nov 2024 01:51:24 +0000
Message-ID: <147801.c2506936518@nixpkgs.nixlore.dev>
In-Reply-To: <147801@nixpkgs.nixlore.dev>
References: <147801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147801#issuecomment-2506936518
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any way to get this working with the FUSE driver instead? seems like the kernel driver is less supported

@ArgentumCation @ca5ua1 Note I personally do not recommend using `fileSystems` for Ceph (or any FUSE network mounts) for "robust" mounts because they are controlled by systemd mount units which, for which systemd refuses to write working automatic-restart-on-failure logic:

* https://github.com/systemd/systemd/issues/4468#issuecomment-334833958

E.g. if `ceph-fuse` crashes, `systemd` will not restart it and there's nothing you can do about it.

In our startup we instead wrote a script that runs the mount in a loop of a `simple`-type systemd service, and also unmount it it restarts and notices that it wasn't properly unmounted. It is robust against failure of any of the Ceph Monitor nodes.

Here's a little code dump to show how the idea. It work for both the FUSE and the kernel mount.

```nix
# MIT license, Copyright 2018 Benaco Ltd
{
  # If you manually `umount` the mount point, this script will fail,
  # restart, and thus immediately remount it. To stop it, use
  # `systemctl stop` instead.
  #
  # Note: We are not using a mount unit here, because of stupid bugs and
  # missing features with those in systemd:
  # * https://github.com/systemd/systemd/issues/7007#issuecomment-352221605
  # * https://github.com/systemd/systemd/issues/7038
  # * https://github.com/systemd/systemd/issues/4468
  #
  # The first one is especially severe, because NixOS's
  # `switch-to-configuration` uses `systemctl reload-or-restart`,
  # and we haven't checked that ceph can `-o remount` correctly.
  systemd.services.myprojectfs-mount =
    let
      deps = [ (ensureUnitExists config "myprojectfs-setup.service") ]
              ++ lib.optional
                  cfg.isContainer
                  (ensureUnitExists config "setupFuseForContainers.service");

      monitorAddresses = map (mon: mon.ipAddress) config.services.ceph-myproject.initialMonitors;
      # We give port 3300 explicitly, because the Ceph kernel mount defaults to port 6789
      # it even when the cluster is running the Ceph msgr-v2 protocol.
      monitorsCommaSep = builtins.concatStringsSep "," (map (a: "${a}:3300") monitorAddresses);
      # The mount needs the MONs given, but we also wait for the MDSs to be ready
      # as those are needed for the mount to work.
      mdsAddresses = map (mds: mds.ipAddress) config.services.ceph-myproject.mdsNodes;
    in
      {
        wantedBy = [ "multi-user.target" ];
        requires = deps;
        after = deps;
        # Note: We do NOT use bash and coreutils' `mkdir -p` here, because
        # `mkdir -p` doesn't work on mount points that are
        # `ENOTCONN` (Transport endpoint not connected).
        # Instead, we do a direct `stat()` in Python to detect precisely
        # in which state the mount point is.
        preStart = makePython3JobScript "myprojectfs-mount-pre-start" ''
          import configparser
          config = configparser.ConfigParser()
          config.read('/etc/ceph/ceph.client.admin.keyring')
          adminKey = config.get('client.admin', 'key')
          with open('/etc/ceph/ceph.mount.secret', 'w') as f:
            f.write(adminKey)

          # Check if a previous fuse invocation got killed; unmount in that case.

          import errno
          import os
          import socket
          import subprocess
          import sys
          import time

          try:
            os.stat('${cfg.myprojectfsMountPath}')
          except OSError as e:
            if e.errno == errno.ENOTCONN:
              print("ENOTCONN detected on ${cfg.myprojectfsMountPath}, probably the fuse process got killed; unmounting...")
              subprocess.check_call(['${pkgs.utillinux}/bin/umount', '${cfg.myprojectfsMountPath}'])
              print("Unmounting succeeded")
            elif e.errno == errno.EACCES:
              print("EACCES detected on ${cfg.myprojectfsMountPath}, probably the Ceph kernel mount got killed; unmounting...")
              subprocess.check_call(['${pkgs.utillinux}/bin/umount', '${cfg.myprojectfsMountPath}'])
              print("Unmounting succeeded")
            elif e.errno == errno.ENOENT:
              os.makedirs('${cfg.myprojectfsMountPath}')
            else:
              raise

          # Starting the fuse mount as root will create a client socket in
          # /var/run/ceph and the directory itself as well if it doesn't
          # exist; if that happens, it creates it with the current user (root)
          # being the owner, so other Ceph-related services (such as
          # `ceph-osd` if the machine is also a Ceph server) running as user
          # `ceph` can no longer write there and will fail to create their
          # admin sockets.
          # See https://github.com/myproject/myproject/issues/665
          # Thus we chown the dir to `ceph` here.
          # It might also be possible to run the mount as the `ceph` user but
          # that requires fuse to be set up to allow that, and we haven't
          # looked into that yet.
          import shutil
          os.makedirs('/var/run/ceph', exist_ok=True)
          shutil.chown('/var/run/ceph', user='${config.users.users.ceph.name}')

          # Tries to connect to the given `port` round-robin across the given `host`,
          # giving each connection `individual_host_timeout_seconds` to connect,
          # and raising `TimeoutError` if no connection succeeded ruing
          # `total_timeout_seconds`.
          def wait_for_port(port, hosts, individual_host_timeout_seconds=3.0, total_timeout_seconds=120.0):
            start_time = time.perf_counter()
            while True:
              for host in hosts:
                print(f"Trying connection to port {mds_port} on host {host} for up to {individual_host_timeout_seconds} seconds...")
                try:
                  with socket.create_connection((host, port), timeout=individual_host_timeout_seconds):
                    return
                except OSError as ex:
                  print(f"Timed out connecting to port {mds_port} on host {host} for up to {individual_host_timeout_seconds} seconds, trying next host")
                  time.sleep(0.01)  # to not busy loop if `len(hosts) == 1`
                  if time.perf_counter() - start_time >= total_timeout_seconds:
                    raise TimeoutError(f'Waited more than {total_timeout_seconds} seconds for the port {port} on any of the hosts {hosts} to start accepting connections.') from ex

          # Wait until Ceph MDSs are reachable
          hosts = ${builtins.toJSON mdsAddresses}
          mds_port = 6800
          total_timeout_seconds = 120  # our clusters should deploy within that time
          print(f"Waiting for Ceph MDS port {mds_port} on any of the hosts {hosts} for up to {total_timeout_seconds} seconds")
          wait_for_port(
            port=mds_port,
            hosts=hosts,
            total_timeout_seconds=total_timeout_seconds,
          )
          print(f"Succeeded waiting for Ceph MDS port {mds_port} any of the hosts {hosts}.")
        '';

        path = [
          cfg.package
          pkgs.fuse # ceph-fuse needs `fusermount`, see https://github.com/NixOS/nixpkgs/issues/147801
          pkgs.utillinux # ceph-fuse needs `mount`, see https://github.com/NixOS/nixpkgs/issues/147801
          pkgs.kmod # `mount.ceph` kernel mounter needs `modprobe`, see https://github.com/NixOS/nixpkgs/issues/147801
        ];

        # TODO: Remove once we're on Ceph >= 18.2.2 or Ceph >= 19.2.0.
        #       See https://tracker.ceph.com/issues/62664
        environment = if cfg.fuse then { LIBMOUNT_FORCE_MOUNT2 = "always"; } else {};

        serviceConfig = {
          # TODO Implement sd_notify support in ceph-fuse so that we know when
          #      it's actually up.
          #      Right now with "simple" when no MDS is up yet, it repeatedly
          #      starts and dies, and consequently so do do other service units
          #      that bind to it.
          #      We can't even work around it with Type=forking and
          #      `ceph-fuse --pid-file` because ceph-fuse forks before it
          #      checks if the MDSs are up.
          Type = if cfg.fuse then "simple" else "notify";

          # Note [systemd-TimeoutStartSec-infinity-for-long-running-startups]:
          # Both the `preStart` as well as the `ExecStart` (relevant when `notify` is used)
          # do network polling and may take arbitrarily long during a network outage;
          # we want to allow recovering from arbitrarily long outages, not only those
          # that are shorter than systemd's default value of 90 seconds.
          # See issue #1926.
          TimeoutStartSec = "infinity";

          ExecStart =
            if cfg.fuse
              # Note that ceph-fuse hangs, instead of exiting with an error, if the given directory doesn't exist, no matter if `--foreground` is given or not.
              then "${cfg.package}/bin/ceph-fuse --foreground ${cfg.myprojectfsMountPath}"
              else
                # Python script that runs `mount` and then watches for that
                # mount still being active, dying outherwise.
                # This makes it behave as a foreground process (like `ceph-fuse`),
                # which `mount` itself cannot do.
                # Note: https://github.com/SFTtech/ceph-mount might be an alternative
                # to shelling out to `mount`.
                makePython3JobScript "myprojectfs-kernel-mount" ''
                  import os
                  import subprocess
                  import sys
                  import time

                  from pathlib import Path

                  mount_needed = True

                  if os.path.ismount("${cfg.myprojectfsMountPath}"):

                    fstype_output = subprocess.check_output([
                      '${pkgs.utillinux}/bin/findmnt',
                      '--noheadings',
                      '--output',
                      'FSTYPE',
                      '${cfg.myprojectfsMountPath}',
                    ], universal_newlines=True).strip()

                    if fstype_output == 'ceph.fuse':
                      print("Already mounted via fuse, unmounting: ${cfg.myprojectfsMountPath}")
                      # Note that we don't pass `--lazy` here, so if something is still
                      # active on this FS, we'll get `target is busy` and this script
                      # will fail; we want this.
                      subprocess.check_call([
                        "${pkgs.utillinux}/bin/umount",
                        "${cfg.myprojectfsMountPath}",
                      ])
                    elif fstype_output == 'ceph':
                      print("Already mounted via kernel mount, not unmounting (change in ceph kernel version requires a reboot, thus remounting is unnecessary)")
                      mount_needed = False
                    else:
                      exit(f"Unknown mount FSTYPE for '${cfg.myprojectfsMountPath}': '{fstype_output}'")

                  if mount_needed:
                    print("Mounting: ${cfg.myprojectfsMountPath}")

                    # Don't use `mount -t ceph` here as it is SUID and will drop PATH,
                    # thus `mount.ceph` would lose access to `modprobe`, see:
                    # https://github.com/NixOS/nixpkgs/issues/147801#issuecomment-1003214861
                    # Instead, directly use `mount.ceph`.

                    subprocess.check_call([
                      "${cfg.package}/bin/mount.ceph",
                      "${monitorsCommaSep}:/",
                      "${cfg.myprojectfsMountPath}",
                      "-o", "name=admin,secretfile=/etc/ceph/ceph.mount.secret,ms_mode=secure",
                    ])

                  dir_paths_with_custom_pools = [
                    # See note [cephfs-default-pool-not-on-ec].
                    ${if (cfg.dataPoolType.tag == "erasure")
                        then ''( Path("${cfg.myprojectfsMountPath}"), "myprojectfs_data_ec" )''
                        else ""
                    }
                  ]
                  for dir_path, pool_name in dir_paths_with_custom_pools:
                    # Note that a CephFS root directory by default already has `ceph.dir.layout.pool` set,
                    # namely to the default pool (see note [cephfs-default-pool-not-on-ec]).
                    # Thus we set it unconditionally with `setfattr`; we cannot check whether
                    # that's necessary to do with `getfattr` (unless we set it only for a subdir),
                    # and `setfattr`ing the pool should be idempotent.
                    dir_path.mkdir(parents=True, exist_ok=True)
                    print(f"Setting pool name for {dir_path} to {pool_name}")
                    subprocess.check_call(["${pkgs.attr}/bin/setfattr", "-n", "ceph.dir.layout.pool", "-v", pool_name, str(dir_path)])

                  # Tell systemd about the success
                  subprocess.check_call([
                    "${pkgs.systemd}/bin/systemd-notify", "--ready"
                  ])

                  while True:
                    if not os.path.ismount("${cfg.myprojectfsMountPath}"):
                      sys.exit("Path is no longer a mount, exiting: ${cfg.myprojectfsMountPath}")
                    time.sleep(0.1)
                '';
          ExecStop =
            if cfg.fuse
              then ""
              else "${pkgs.utillinux}/bin/umount ${cfg.myprojectfsMountPath}";
          # Retry forever with 0.5 seconds sleep
          Restart = "always";
          RestartSec = "500ms";
        };
        unitConfig = {
          StartLimitIntervalSec = 0; # ensure Restart=always is always honoured
        };
      };

  systemd.services.myprojectfs-mounted =
    let deps = [ (ensureUnitExists config "myprojectfs-mount.service") ];
    in {
      requiredBy = [ "multi-user.target" ];
      requires = deps;
      after = deps;

      preStart = ''
        while true; do
          if grep "${if cfg.fuse then "ceph-fuse ${cfg.myprojectfsMountPath} fuse.ceph-fuse" else " ${cfg.myprojectfsMountPath} ceph "}" /proc/mounts; then
            if touch ${cfg.myprojectfsMountPath}/.myprojectfs-writable; then
              break
            else
              echo "myprojectfs isn't writable"
            fi
          else
            echo "myprojectfs isn't mounted yet"
          fi
          sleep 0.1
        done
      '';

      serviceConfig = {
        # We don't need note [systemd-TimeoutStartSec-infinity-for-long-running-startups] here because
        # as per https://www.freedesktop.org/software/systemd/man/systemd.service.html#TimeoutStartSec=
        #     when Type=oneshot is used, [..] the timeout is disabled by default
        Type = "oneshot";

        # RemainAfterExit is especially important here because other units
        # use `bindsTo` dependencies on this service, and those only work
        # when this service is active; without this, it becomes
        # `inactive (dead)` once it has started.
        RemainAfterExit = true;
        ExecStart = ''/run/current-system/sw/bin/true'';
      };
    };
}
```
