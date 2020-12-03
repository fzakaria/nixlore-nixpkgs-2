From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dolphinEmu: install udev rules on linux
Date: Thu, 03 Dec 2020 08:25:34 +0000
Message-ID: <105749.rc534905124@nixpkgs.nixlore.dev>
In-Reply-To: <105749.patch.f83f1061de86@nixpkgs.nixlore.dev>
References: <105749@nixpkgs.nixlore.dev> <105749.patch.f83f1061de86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105749#discussion_r534905124
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/default.nix b/pkgs/misc/emulators/dolphin-emu/default.nix
> @@ -108,6 +108,11 @@ stdenv.mkDerivation rec {
>      sfml
>    ];
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    mkdir -p $out/etc/udev/rules.d/
> +    cp $src/Data/51-usb-device.rules $out/etc/udev/rules.d/

```suggestion
    install -D $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
```
