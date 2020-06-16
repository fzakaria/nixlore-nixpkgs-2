From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LightDM background no longer can be set to a simple color, conflicting with the documentation
Date: Tue, 16 Jun 2020 14:41:43 +0000
Message-ID: <90558.c644809432@nixpkgs.nixlore.dev>
In-Reply-To: <90558@nixpkgs.nixlore.dev>
References: <90558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90558#issuecomment-644809432
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting.

Looks like the option actually affects several packages, each having a slightly different semantics:

* [Enso-OS](https://github.com/NixOS/nixpkgs/blob/823d171956312ba2bdba0359f0448cd6d838cb75/nixos/modules/services/x11/display-managers/lightdm-greeters/enso-os.nix#L15) (fork of an ancient version of Pantheon greeter, the current version uses [hardcoded texture](https://github.com/elementary/greeter/blob/931d001998cf207a079516d99b0852f90d3568df/compositor/SystemBackground.vala#L60-L62)) [only supports paths](https://github.com/nick92/Enso-OS/blob/c949a8ca8268ad6b7c38d401207dff8cb6ceaee3/greeter/src/Widgets/Wallpaper.vala#L48-L72)
* [GTK](https://github.com/NixOS/nixpkgs/blob/823d171956312ba2bdba0359f0448cd6d838cb75/nixos/modules/services/x11/display-managers/lightdm-greeters/gtk.nix#L25) greeter supports [both image  and colour](https://github.com/Xubuntu/lightdm-gtk-greeter/blob/7531db037e24d138f906100117a09a60c79b89d2/src/greeterbackground.c#L1145-L1175) in the same key.
* [Mini](https://github.com/NixOS/nixpkgs/blob/823d171956312ba2bdba0359f0448cd6d838cb75/nixos/modules/services/x11/display-managers/lightdm-greeters/mini.nix#L35) greeter [only supports paths](https://github.com/prikhi/lightdm-mini-greeter/blob/073b6876d418c97d6bd82cb122617cd1434008ca/src/ui.c#L293-L296) but has a [separate setting](https://github.com/prikhi/lightdm-mini-greeter/blob/073b6876d418c97d6bd82cb122617cd1434008ca/src/config.c#L93-L100) for colour, which we do not use.

Not sure if we should update the description to respect the lowest common denominator or support both path and colour (either without any check as before or add an assertion).
