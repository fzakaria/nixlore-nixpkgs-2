From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clpm: fix darwin build
Date: Fri, 14 May 2021 20:59:08 +0000
Message-ID: <123029.rc632801393@nixpkgs.nixlore.dev>
In-Reply-To: <123029.rc632778474@nixpkgs.nixlore.dev>
References: <123029@nixpkgs.nixlore.dev> <123029.rc632778474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123029#discussion_r632801393
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/clpm/default.nix b/pkgs/development/tools/clpm/default.nix
> @@ -25,8 +25,8 @@ stdenv.mkDerivation rec {
>    buildPhase = ''
>      runHook preBuild
>  
> -    ln -s ${openssl.out}/lib/libcrypto.so.* .
> -    ln -s ${openssl.out}/lib/libssl.so.* .
> +    ln -s ${openssl.out}/lib/libcrypto.* .

Is targetPlatform not better here?

The naming convention is unfortunately not the same between Linux and Darwin:
 - `libssl.so.1.1`
 - `libssl.1.1.dylib`

So I guess we'd have to do:

```sh
ln -s ${openssl.out}/lib/libcrypto*${stdenv.targetPlatform.extensions.sharedLibrary}* .
```
