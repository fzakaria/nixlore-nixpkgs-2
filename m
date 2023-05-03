From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpsoffice: no steam-run
Date: Wed, 03 May 2023 12:57:56 +0000
Message-ID: <229588.rc1183651751@nixpkgs.nixlore.dev>
In-Reply-To: <229588.rc1183626596@nixpkgs.nixlore.dev>
References: <229588@nixpkgs.nixlore.dev> <229588.rc1183626596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229588#discussion_r1183651751
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -54,6 +53,10 @@ stdenv.mkDerivation rec {
>      nspr
>      mesa
>      libtiff
> +    udev

`auto-patchelf` will add `runtimeDependencies` to an elf file when the file “is dynamic executable”

https://github.com/NixOS/nixpkgs/blob/b612fe36b2bb3b5c5e625cf66e959c447e5dd0a1/pkgs/build-support/setup-hooks/auto-patchelf.py#L205-L211

which means it shoud have an `.interp` section

https://github.com/NixOS/nixpkgs/blob/b612fe36b2bb3b5c5e625cf66e959c447e5dd0a1/pkgs/build-support/setup-hooks/auto-patchelf.py#L34-L38

However, `$out/opt/kingsoft/wps-office/office6/addons/cef/libcef.so` is not a dynamic executable. It is a library, not an executable. Thus adding `runtimeDependencies` will not work for it.
