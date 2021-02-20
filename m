From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgcrypt: disable asm on aarch64-darwin
Date: Sat, 20 Feb 2021 22:50:40 +0000
Message-ID: <113752.rc579719754@nixpkgs.nixlore.dev>
In-Reply-To: <113752.patch.dd54d77845d4@nixpkgs.nixlore.dev>
References: <113752@nixpkgs.nixlore.dev> <113752.patch.dd54d77845d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113752#discussion_r579719754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgcrypt/default.nix b/pkgs/development/libraries/libgcrypt/default.nix
> @@ -28,7 +28,8 @@ stdenv.mkDerivation rec {
>      ++ lib.optional enableCapabilities libcap;
>  
>    configureFlags = [ "--with-libgpg-error-prefix=${libgpgerror.dev}" ]
> -   ++ lib.optional stdenv.hostPlatform.isMusl "--disable-asm";
> +   ++ lib.optional stdenv.hostPlatform.isMusl "--disable-asm"
> +   ++ lib.optional (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) "--disable-asm"; # https://dev.gnupg.org/T5157

```suggestion
   ++ lib.optional (stdenv.hostPlatform.isMusl || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)) "--disable-asm"; # for darwin see https://dev.gnupg.org/T5157
```
