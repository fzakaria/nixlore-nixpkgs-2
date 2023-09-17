From: "chrillefkr" <chrillefkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ulauncher does not show installed apps
Date: Sun, 17 Sep 2023 21:11:11 +0000
Message-ID: <214668.c1722569860@nixpkgs.nixlore.dev>
In-Reply-To: <214668@nixpkgs.nixlore.dev>
References: <214668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214668#issuecomment-1722569860
X-GitHub-Login: chrillefkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experienced the same problem, which was because I was running ulauncher through systemd. Systemd sets PATH environment variable to some standard value for the service, as described [here](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#Environment%20Variables%20Set%20or%20Propagated%20by%20the%20Service%20Manager).

My solution was to write a small wrapper script to setup the PATH variable before starting ulauncher, as such:

```nix
  systemd.user.services.ulauncher = {
    Unit = {
      Description = "Linux Application Launcher";
      Documentation = [ "https://ulauncher.io/" ];
    };

    Service = {
      Type = "Simple";
      Restart = "Always";
      RestartSec = 1;
      ExecStart = pkgs.writeShellScript "ulauncher-env-wrapper.sh" ''
        export PATH="''${XDG_BIN_HOME}:$HOME/.nix-profile/bin:/etc/profiles/per-user/$USER/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"
        export GDK_BACKEND=x11
        exec ${pkgs.ulauncher}/bin/ulauncher --hide-window
      '';
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
```
