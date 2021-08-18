From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS power.ups module does not generate all needed config files
Date: Wed, 18 Aug 2021 04:12:12 +0000
Message-ID: <91681.c900798042@nixpkgs.nixlore.dev>
In-Reply-To: <91681@nixpkgs.nixlore.dev>
References: <91681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91681#issuecomment-900798042
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been working on `nut` today and wanted to put some notes here. Using version 2.7.4.

First, `NUT_STATEPATH` isn't used by `upsd` for PIDs and it will try to write to `/var/state/ups/`. `./configure` flags `--with-statepath`, `--with-altpidpath`, ` --with-pidpath` may be needed instead of environment variables until a 2.7.5 release. Ref: https://github.com/networkupstools/nut/pull/473

Using `upsd -D` for debug makes it non-forking, requiring a change to the systemd unit `Type`.

I was able to get `upsd` to run as non-root:
```
  users.users.nut = {
    isSystemUser = true;
  };

  services.udev.extraRules = ''
    SUBSYSTEM=="usb", ATTRS{idVendor}=="8087", ATTRS{idProduct}=="0024", OWNER="nut" SYMLINK+="usb/ups"
  '';

  systemd.services.upsd.serviceConfig.User = "nut";
```

I'm still working on understanding how to manage state directories in NixOS but this was needed:
```
  systemd.tmpfiles.rules = [
    "d '/var/lib/nut/'              0700 nut nogroup - -"
  ];
```
