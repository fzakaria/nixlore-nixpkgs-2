From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webex: application doesn't start after some reboots
Date: Mon, 09 Feb 2026 15:32:34 +0000
Message-ID: <254950.c3872448930@nixpkgs.nixlore.dev>
In-Reply-To: <254950@nixpkgs.nixlore.dev>
References: <254950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254950#issuecomment-3872448930
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hacked something together to make sure when ever an autoupdate happens since Webex will then install a local overwrite .desktop file ~/.local/share to trigger a removal of said file and the new Launcher FIles.

Tho it would be nice if there is a way the package can prevent this but for now this is a pretty good workaround.
```

  # ---------------------------------------------------------------------------
  # Webex Hacks
  # ---------------------------------------------------------------------------
  # Path unit that watches for webex.desktop and auto-updates
  systemd.user.paths.webex-watcher = {
    description = "Watch for Webex desktop file";
    # Start when graphical session is ready
    wantedBy = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];

    pathConfig = {
      PathExistsGlob = [
        "%h/.local/share/applications/webex.desktop"
        "%h/.local/share/applications/Webex.desktop"
      ];
      # Trigger the service when detected
      Unit = "webex-remover.service";
    };
  };

  # Service that runs when path is triggered
  systemd.user.services.webex-remover = {
    description = "Remove Webex desktop file";
    serviceConfig.Type = "oneshot";

    script = ''
      echo "Removing Webex desktop file..."
      rm -f "$HOME/.local/share/applications/webex.desktop"
      rm -f "$HOME/.local/share/applications/Webex.desktop"
      rm -rf "$HOME/.local/share/WebexLauncher"
      rm -rf "$HOME/.local/share/webexLauncher"
    '';
  };
```
