From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam doesn't detect Xbox controllers when already running
Date: Mon, 20 Jun 2022 17:54:39 +0000
Message-ID: <101281.c1160710289@nixpkgs.nixlore.dev>
In-Reply-To: <101281@nixpkgs.nixlore.dev>
References: <101281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101281#issuecomment-1160710289
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I debugged a bit during the christmas holiday, based on some info in either this issue or some other... By applying a patch (linked from the issue) I was able to see udev starting to detect hotplugging the controller in the Steam FHS env (it didn't detect these events by default), but still Steam wouldn't pick up the hotplugged controller.

I found my experimental config snippet from back then:

```nix
  nixpkgs.overlays = [
    (final: prev:
      let
        systemdPatched = prev.systemd.overrideAttrs (oldAttrs: {
          patches = (oldAttrs.patches or []) ++ [
            "${pkgs.path}/pkgs/applications/blockchains/ledger-live-desktop/systemd.patch"
          ];
        });
      in
      {
        # This change makes `udevadm monitor` emit events inside `steam-run
        # bash`. The bug can be observed *without* this patch by running
        # `SYSTEMD_LOG_LEVEL=debug udevadm monitor` inside `steam-run bash` and
        # observing the "sd-device-monitor: Sender uid=N, message ignored"
        # messsage. However, it doesn't make *steam* detect devices
        # dynamically.
        steam = prev.steam.override {
          extraPkgs = pkgs: [ systemdPatched ];
          extraLibraries = pkgs: [ systemdPatched ];
        };
      })
  ];
  systemd.services.systemd-udevd.serviceConfig.Environment = [
    "SYSTEMD_LOG_LEVEL=debug"
  ];
```

AFAIR, I was worried that steam itself didn't use the patched libudev, but I'm pretty sure I looked up the process map and found it had (only) loaded the patched libudev, so I'm not sure what's going on. Didn't look at it since.
