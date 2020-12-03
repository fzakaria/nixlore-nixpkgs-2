From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dolphinEmu: install udev rules on linux
Date: Thu, 03 Dec 2020 08:25:52 +0000
Message-ID: <105749.rc534905718@nixpkgs.nixlore.dev>
In-Reply-To: <105749.patch.3b428cf65bff@nixpkgs.nixlore.dev>
References: <105749@nixpkgs.nixlore.dev> <105749.patch.3b428cf65bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105749#discussion_r534905718
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/master.nix b/pkgs/misc/emulators/dolphin-emu/master.nix
> @@ -71,6 +71,9 @@ in stdenv.mkDerivation rec {
>    postInstall = ''
>      cp -r ${desktopItem}/share/applications $out/share
>      ln -sf $out/bin/dolphin-emu $out/bin/dolphin-emu-master
> +  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
> +    mkdir -p $out/etc/udev/rules.d/
> +    cp $src/Data/51-usb-device.rules $out/etc/udev/rules.d/

```suggestion
    install -D $src/Data/51-usb-device.rules $out/etc/udev/rules.d/51-usb-device.rules
```
