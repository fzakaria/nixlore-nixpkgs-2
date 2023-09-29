From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unit circular dependency when binding systemd.sockets.*.socketConfig.BindToDevice to a Wireguard interface
Date: Fri, 29 Sep 2023 10:19:42 +0000
Message-ID: <258013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258013
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I use networking.wireguard to setup a Wireguard interface, wg0.

Then I bind a socket to wg0 like:

```
  systemd.sockets.http-proxy = {
    listenStreams = [ "0.0.0.0:80" ];
    socketConfig = {
      Accept = false;
      BindToDevice = "wg0";
    };
    wantedBy = [ "sockets.target" ];
  };
```

Boot then takes >1min30s, which seems to be the time out that systemd sockets are willing to wait for devices that are being bound to.

```
$ systemd-analyze critical-chain network.target
The time when unit became active or started is printed after the "@" character.
The time the unit took to start is printed after the "+" character.

network.target @1min 33.073s
└─network-local-commands.service @1min 33.001s +51ms
  └─network-setup.service @1min 32.505s +407ms
    └─network-pre.target @1min 32.401s
      └─nftables.service @1min 31.678s +685ms
        └─basic.target @1min 31.516s
          └─sockets.target @1min 31.504s
            └─http-proxy.socket @6.941s
              └─sysinit.target @6.705s
                └─systemd-update-done.service @6.608s +63ms
                  └─systemd-journal-catalog-update.service @6.196s +135ms
                    └─systemd-tmpfiles-setup.service @4.668s +105ms
                      └─local-fs.target @4.536s
                        └─run-credentials-systemd\x2dtmpfiles\x2dsetup.service.mount @4.733s
                          └─local-fs-pre.target @2.997s
                            └─systemd-tmpfiles-setup-dev.service @2.695s +285ms
                              └─kmod-static-nodes.service @1.583s +488ms
                                └─systemd-journald.socket
                                  └─system.slice
                                    └─-.slice
```

From kmesg:

```
$ journalctl | grep -i wg0
Sep 29 09:47:00 host systemd[1]: sys-subsystem-net-devices-wg0.device: Job sys-subsystem-net-devices-wg0.device/start timed out.
Sep 29 09:47:00 host systemd[1]: Timed out waiting for device /sys/subsystem/net/devices/wg0.
Sep 29 09:47:00 host systemd[1]: sys-subsystem-net-devices-wg0.device: Job sys-subsystem-net-devices-wg0.device/start failed with result 'timeout'.
Sep 29 09:47:00 host systemd[1]: Starting WireGuard Tunnel - wg0 - Key Generator...
Sep 29 09:47:00 host systemd[1]: Finished WireGuard Tunnel - wg0 - Key Generator.
Sep 29 09:47:01 host systemd[1]: Starting WireGuard Tunnel - wg0...
Sep 29 09:47:01 host systemd[1]: Finished WireGuard Tunnel - wg0.
```

### Expected behavior
No circular dependencies, and boot is quick.

### Explanation

* wireguard-wg0.service creates `/sys/subsystem/net/devices/wg0` and depends transitvely on network.target, sockets.target, http-proxy.socket
* http-proxy.socket depends on `/sys/subsystem/net/devices/wg0`

This is a circular dependency, which consequently fails with a timeout (1min30s).

### Notify maintainers

@jian-lin as author of the related https://github.com/NixOS/nixpkgs/pull/165474 (which LGTM!)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.4, NixOS, 23.11 (Tapir), 23.11.20230919.5ba549e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - channels(tom): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258013
