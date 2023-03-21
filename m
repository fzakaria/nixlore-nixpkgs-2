From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] newlib: improve the nano version
Date: Tue, 21 Mar 2023 18:12:13 +0000
Message-ID: <222401.rc1143818460@nixpkgs.nixlore.dev>
In-Reply-To: <222401.patch.eca3d38d188d@nixpkgs.nixlore.dev>
References: <222401@nixpkgs.nixlore.dev> <222401.patch.eca3d38d188d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222401#discussion_r1143818460
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
> @@ -45,6 +54,18 @@ stdenv.mkDerivation rec {
> [...]
>    dontDisableStatic = true;
>  
> +  # apply necessary nano changes from https://developer.arm.com/-/media/Files/downloads/gnu/12.2.rel1/manifest/copy_nano_libraries.sh?rev=4c50be6ccb9c4205a5262a3925317073&hash=1375A7B0A1CD0DB9B9EB0D2B574ADF66
> +  postInstall = lib.optionalString nanoizeNewlib ''
> +    mkdir -p $out/${stdenv.targetPlatform.config}/include/newlib-nano
> +    cp $out/${stdenv.targetPlatform.config}/include/newlib.h $out/${stdenv.hostPlatform.config}/include/newlib-nano/
> +
> +    cd $out/${stdenv.targetPlatform.config}/lib

Is it safe to `cd` in a hook and not restore the default directory here?
