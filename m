From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentabletdriver package crashes due to missing GSettings schema path
Date: Tue, 02 Aug 2022 15:22:30 +0000
Message-ID: <184652.c1202811333@nixpkgs.nixlore.dev>
In-Reply-To: <184652@nixpkgs.nixlore.dev>
References: <184652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184652#issuecomment-1202811333
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like opentabletdriver correctly uses `wrapGAppsHook` as [required](https://nixos.org/manual/nixpkgs/stable/#sec-language-gnome) for apps using GTK:

https://github.com/NixOS/nixpkgs/blob/8849b7ae5c1c1fa1da78edb625b2c8b95def3add/pkgs/tools/X11/opentabletdriver/default.nix#L45

but looks like the `${gtk3}/share/gsettings-schemas/${gtk3.name}` is missing from `XDG_DATA_DIRS` in the `bin/otd-gui` wrapper. Probably because `buildDotnetModule` is doing something weird again.

cc @IvarWithoutBones
