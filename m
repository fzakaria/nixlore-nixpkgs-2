From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: init
Date: Mon, 21 Jun 2021 09:23:54 +0000
Message-ID: <127245.c864879823@nixpkgs.nixlore.dev>
In-Reply-To: <127245@nixpkgs.nixlore.dev>
References: <127245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127245#issuecomment-864879823
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, i've tested with the following configuration:
```nix
{ pkgs, ... }: {
  boot.kernelPackages = pkgs.linuxPackages_latest;
  # for some reason i get operation not permitted ...
  system.activationScripts.init_disks = ''
    echo " writing do_test.sh"
    cat <<EOF >/root/do_test.sh
    #!/bin/sh
    set -x
    mkdir -p /media/{1,2,3,par}
    for i in 1 2 3 par;do
      truncate -s 1M /\$i.ext4
      ${pkgs.e2fsprogs}/bin/mkfs.ext4 -F /\$i.ext4
      echo mount -text4 -o loop /\$i.ext4 /media/\$i
      mount -text4 -o loop /\$i.ext4 /media/\$i
    done

    echo "ONE" > /media/1/first_file
    echo "TWO" > /media/2/second_file
    echo "THREE" > /media/3/third_file
    EOF

  '';
  services.openssh.enable = true;
  snapraid ={
    enable = true;
    dataDisks = {
      one = "/media/1";
      two = "/media/2";
      three = "/media/3";
    };
    parityFiles = [
      "/media/par/par.parity"
    ];
    contentFiles = [
      "/media/1/1.content"
      "/media/2/2.content"
      "/media/3/3.content"
      "/media/par/par.content"
    ];
  };
}
```
however i am getting now the following error after running the following commands:
```
root@nixos> sh /root/do_test.sh                                                                                                                        ~/r/nixos-shell
...
root@nixos> systemctl start snapraid-sync                                                                                                              ~/r/nixos-shell
Job for snapraid-sync.service failed because the control process exited with error code.
See "systemctl status snapraid-sync.service" and "journalctl -xe" for details.
[1] root@nixos> systemctl status snlastapraid-sync | ncat                                                                                                  ~/r/nixos-shell
● snapraid-sync.service - Synchronize the state of the SnapRAID array
     Loaded: loaded (/nix/store/54mi7vbcmvn8mpi4wscd52s7m9ysvx8k-unit-snapraid-sync.service/snapraid-sync.service; linked; vendor preset: enabled)
     Active: failed (Result: exit-code) since Mon 2021-06-21 09:19:50 UTC; 17s ago
TriggeredBy: ● snapraid-sync.timer
    Process: 891 ExecStartPre=/nix/store/nn4g4glggacm3bw4bjndgz8kbhyxkfp1-snapraid-11.5/bin/snapraid touch (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 28ms

Jun 21 09:19:50 nixos snapraid[891]: No content file found. Assuming empty.
Jun 21 09:19:50 nixos snapraid[891]: Setting sub-second timestamps...
Jun 21 09:19:50 nixos snapraid[891]: Saving state to /media/1/1.content...
Jun 21 09:19:50 nixos snapraid[891]: Saving state to /media/2/2.content...
Jun 21 09:19:50 nixos snapraid[891]: Saving state to /media/3/3.content...
Jun 21 09:19:50 nixos snapraid[891]: Saving state to /media/par/par.content...
Jun 21 09:19:50 nixos snapraid[891]: Error removing the stale content file '/media/par/par.content.tmp'. Read-only file system.
Jun 21 09:19:50 nixos systemd[1]: snapraid-sync.service: Control process exited, code=exited, status=1/FAILURE
Jun 21 09:19:50 nixos systemd[1]: snapraid-sync.service: Failed with result 'exit-code'.
Jun 21 09:19:50 nixos systemd[1]: Failed to start Synchronize the state of the SnapRAID array.
```
I definitly will replace my current hand-built module of snapraid with this cool module once everything works! (currently residing https://git.shackspace.de/rz/stockholm/blob/master/makefu/3modules/snapraid.nix in and the configuration at https://git.shackspace.de/rz/stockholm/blob/master/makefu/1systems/omo/hw/omo.nix#L50-57
