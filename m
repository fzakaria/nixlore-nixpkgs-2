From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: InfinityGhost/OpenTabletDriver
Date: Sat, 26 Dec 2020 20:23:40 +0000
Message-ID: <107544.c751392734@nixpkgs.nixlore.dev>
In-Reply-To: <107544@nixpkgs.nixlore.dev>
References: <107544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107544#issuecomment-751392734
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/107638 have an initial build of OpenTabletDriver 0.4.2. It almost works, but needs some manual setup:

- Start the `OpenTabletDriver.Daemon` manually before opening `OpenTabletDriver.UX.Gtk`. Alternatively, you can start the daemon as an systemd user service, something like this:

    ```nix
     systemd.user.services.opentabletdriver = {
      description = "Open source, cross-platform, user-mode tablet driver";
      wantedBy = [ "graphical-session.target" ];
      partOf = [ "graphical-session.target" ];
      serviceConfig = {
        Restart = "on-failure";
        RestartSec = 3;
        # Necessary so the Daemon starts with the correct configuration, otherwise it doesn't know any tablets model
        ExecStart="${opentabletdriver}/bin/OpenTabletDriver.Daemon -c ${opentabletdriver}/lib/OpenTabletDriver/Configurations";
      };
    };
    ```
- For now, you need to add `service.udev.packages = [ opentabletdriver.udev ];` manually to your `/etc/nixos/configuration.nix`. This can be fixed if we add a `hardware.opentabletdriver` module, that once enabled do this automatically (and it may also create a systemd user service, fixing the first issue too)

Now, while it builds and kinda works, I can't seem to make it detect my tablet (Huion HS64). I thought something was wrong with the udev rules but looking at the udev logs it seems that the rules are being applied correctly. The connection between the GUI and daemon itself seems fine, since it does redirect the logs to the daemon. So now I am stuck.

@cidkidnix Do you have some idea on how to solve the issue above?
