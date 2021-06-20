From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: init
Date: Sun, 20 Jun 2021 21:43:55 +0000
Message-ID: <127245.c864615614@nixpkgs.nixlore.dev>
In-Reply-To: <127245@nixpkgs.nixlore.dev>
References: <127245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127245#issuecomment-864615614
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @lunik1! I found some time to try your PR.

i tried snapraid with [nixos-shell]( https://github.com/Mic92/nixos-shell ) with the following config:
```nix
{ pkgs, ... }: {
  boot.kernelPackages = pkgs.linuxPackages_latest;
  system.activationScripts.init_disks = ''
    mkdir -p /media/{1,2,3,par}

    echo "ONE" > /media/1/first_file
    echo "TWO" > /media/2/second_file
    echo "THREE" > /media/3/third_file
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
however when trying your patch onto the latest master and setting NIX_PATH to this checkout i get the following error:
```bash
root@nixos> systemctl start snapraid-sync.service
Job for snapraid-sync.service failed because the control process exited with error code.
See "systemctl status snapraid-sync.service" and "journalctl -xe" for details.
root@nixos> systemctl status snapraid-sync
● snapraid-sync.service - Synchronize the state of the SnapRAID array
     Loaded: loaded (/nix/store/wq12yh9fxppa41lszc23aqyk2qp6589z-unit-snapraid-sync.service/snapraid-sync.service; linked; vendor preset: enabled)
     Active: failed (Result: exit-code) since Sun 2021-06-20 21:37:40 UTC; 31s ago
TriggeredBy: ● snapraid-sync.timer
    Process: 941 ExecStartPre=/nix/store/nn4g4glggacm3bw4bjndgz8kbhyxkfp1-snapraid-11.5/bin/snapraid touch (code=exited, status=226/NAMESPACE)
         IP: 0B in, 0B out
        CPU: 3ms

Jun 20 21:37:40 nixos systemd[1]: Starting Synchronize the state of the SnapRAID array...
Jun 20 21:37:40 nixos systemd[941]: snapraid-sync.service: Failed to set up mount namespacing: /run/systemd/unit-root/media/par/par.content: No such file or directory
Jun 20 21:37:40 nixos systemd[941]: snapraid-sync.service: Failed at step NAMESPACE spawning /nix/store/nn4g4glggacm3bw4bjndgz8kbhyxkfp1-snapraid-11.5/bin/snapraid: No such file or directory
Jun 20 21:37:40 nixos systemd[1]: snapraid-sync.service: Control process exited, code=exited, status=226/NAMESPACE
Jun 20 21:37:40 nixos systemd[1]: snapraid-sync.service: Failed with result 'exit-code'.
Jun 20 21:37:40 nixos systemd[1]: Failed to start Synchronize the state of the SnapRAID array.
```

am i missing something?
