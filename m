From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2_efi: fix cross-compilation
Date: Thu, 22 Apr 2021 01:06:03 +0000
Message-ID: <119711.rc617992195@nixpkgs.nixlore.dev>
In-Reply-To: <119711.patch.4df002c43283@nixpkgs.nixlore.dev>
References: <119711@nixpkgs.nixlore.dev> <119711.patch.4df002c43283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119711#discussion_r617992195
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
> @@ -64,6 +64,7 @@ stdenv.mkDerivation rec {
>      echo 'echo "Compile grub2 with { kbdcompSupport = true; } to enable support for this command."' >> util/grub-kbdcomp.in
>    '';
>  
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
>    nativeBuildInputs = [ bison flex python3 pkg-config autoconf automake gettext ];

Almost forgot to come back here with the fix.

With this, and changes in `iso-image.nix` part of WIP work not yet in a PR, I was able to successfully cross-compile a UEFI iso image.

Yes, `freetype` has to stay in both build inputs.

```suggestion
  nativeBuildInputs = [ bison flex python3 pkg-config autoconf automake gettext freetype ];
```
