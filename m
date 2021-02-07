From: "radhus" <radhus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "A stop job is running for container" on host shut down
Date: Sun, 07 Feb 2021 11:57:30 +0000
Message-ID: <109695.c774662261@nixpkgs.nixlore.dev>
In-Reply-To: <109695@nixpkgs.nixlore.dev>
References: <109695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109695#issuecomment-774662261
X-GitHub-Login: radhus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue. Note that I am very new to NixOS, so I might have missed something 😅 

This is a workaround that works for me:
```nix
  systemd.services."shutdown-containers" = {
    description = "Workaround for nixos-containers shutdown";
    enable = true;

    unitConfig = {
      DefaultDependencies = false;
      RequiresMountFor = "/";
    };
    before = [ "shutdown.target" "reboot.target" "halt.target" "final.target" ];
    wantedBy = [ "multi-user.target" ];

    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = pkgs.writeScript "containers-shutdown" ''
        #! ${pkgs.runtimeShell} -e
        ${pkgs.nixos-container}/bin/nixos-container list | while read container; do
          ${pkgs.nixos-container}/bin/nixos-container stop $container
        done
      '';
    };
  };
```
