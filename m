From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Sat, 11 May 2024 15:17:46 +0000
Message-ID: <189851.c2105929998@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-2105929998
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me (xfce+i3) services.xserver.windowManager.i3.updateSessionEnvironment was not enough and I needed to add delay this way:
```nix
    systemd.user.services."wait-for-full-path" = {
      description = "wait for systemd units to have full PATH";
      wantedBy = [ "xdg-desktop-portal.service" ];
      before = [ "xdg-desktop-portal.service" ];
      path = with pkgs; [ systemd coreutils gnugrep ];
      script = ''
        ispresent () {
          systemctl --user show-environment | grep -E '^PATH=.*/.nix-profile/bin'
        }
        while ! ispresent; do
          sleep 0.1;
        done
      '';
      serviceConfig = {
        Type = "oneshot";
        TimeoutStartSec = "60";
      };
    };
```
This waits for ~/.nix-profile/bin to appear in PATH
