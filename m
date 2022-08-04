From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd doesn't restore backlight levels
Date: Thu, 04 Aug 2022 08:14:13 +0000
Message-ID: <178345.c1204918765@nixpkgs.nixlore.dev>
In-Reply-To: <178345@nixpkgs.nixlore.dev>
References: <178345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178345#issuecomment-1204918765
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> {
>   boot.initrd.systemd.additionalUpstreamUnits = [ "systemd-backlight@.service" ];
>   boot.initrd.services.udev.packages = [ config.systemd.package ];
> }
> ```

Doesn't do anything for me, even after adding `boot.initrd.systemd.storePaths = [ "${config.boot.initrd.systemd.package}/lib/systemd/systemd-backlight" ];`. The unit doesn't start up, and I still see the IRQ error I mentioned above, which is why I'm pretty sure it's a hardware issue in my case.

Also, adding `boot.initrd.services.udev.packages = [ config.systemd.package ];` somehow delays the vconsole setup until after the LUKS decryption, so I have to type in my passphrase in QWERTY.
