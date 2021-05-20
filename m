From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phosh does not start g-s-d
Date: Thu, 20 May 2021 05:59:17 +0000
Message-ID: <123735.c844725021@nixpkgs.nixlore.dev>
In-Reply-To: <123735@nixpkgs.nixlore.dev>
References: <123735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123735#issuecomment-844725021
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using the systemd service, which in turn is inspired by that upstream service.

 - https://github.com/NixOS/mobile-nixos/pull/352/files#diff-d54a364f462ceeb609e5441a05525e70355cef100366f30c50b80a70e2dc4827R38-R61

I'm really not familiar with the systemd + user session stuff here, and I tried adding all the `Wants` from `systemctl --user cat graphical-session.target` to that session, but it doesn't start things.


```
systemd.services.phosh = {
  wantedBy = [ "graphical.target" ];
  serviceConfig = {
    ExecStart = "${pkgs.phosh}/bin/phosh";
    User = 1000;
    PAMName = "login";
    WorkingDirectory = "~";

    # XXX
    TTYPath = "/dev/tty7";
    TTYReset = "yes";
    TTYVHangup = "yes";
    TTYVTDisallocate = "yes";

    StandardInput = "tty-fail";
    StandardOutput = "journal";
    StandardError = "journal";

    # XXX
    UtmpIdentifier = "tty7";
    UtmpMode = "user";

    Restart = "always";
  };
  wants = [
    # Workaround for: https://github.com/NixOS/nixpkgs/issues/123735
    # Must be in sync with gnome.session
    # systemctl --user cat gnome-session@gnome.target
    "org.gnome.SettingsDaemon.A11ySettings.target"
    "org.gnome.SettingsDaemon.Color.target"
    "org.gnome.SettingsDaemon.Datetime.target"
    "org.gnome.SettingsDaemon.Housekeeping.target"
    "org.gnome.SettingsDaemon.Keyboard.target"
    "org.gnome.SettingsDaemon.MediaKeys.target"
    "org.gnome.SettingsDaemon.Power.target"
    "org.gnome.SettingsDaemon.PrintNotifications.target"
    "org.gnome.SettingsDaemon.Rfkill.target"
    "org.gnome.SettingsDaemon.ScreensaverProxy.target"
    "org.gnome.SettingsDaemon.Sharing.target"
    "org.gnome.SettingsDaemon.Smartcard.target"
    "org.gnome.SettingsDaemon.Sound.target"
    "org.gnome.SettingsDaemon.UsbProtection.target"
    "org.gnome.SettingsDaemon.Wacom.target"
    "org.gnome.SettingsDaemon.XSettings.target"
  ];
};
```

I assume this is a split from between user and non-user services. As `phosh` is a system service this way.

Is the solution to have this be a user service? Though that wouldn't help with a gdm-started session, right?
