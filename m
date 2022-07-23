From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: re-enable tests for darwin
Date: Sat, 23 Jul 2022 05:26:22 +0000
Message-ID: <171744.rc928080758@nixpkgs.nixlore.dev>
In-Reply-To: <171744.patch.f87f5ae301c3@nixpkgs.nixlore.dev>
References: <171744@nixpkgs.nixlore.dev> <171744.patch.f87f5ae301c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171744#discussion_r928080758
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -94,8 +94,10 @@ stdenv.mkDerivation rec {
>  
>    doCheck =
>      (stdenv.hostPlatform == stdenv.buildPlatform) &&
> -    !stdenv.isDarwin &&
>      stdenv.hostPlatform.libc != "musl";
> +  preCheck = lib.optional stdenv.isDarwin ''
> +    export DYLD_LIBRARY_PATH="$PWD/.libs:$DYLD_LIBRARY_PATH"

It worked for me with just `export DYLD_LIBRARY_PATH="$PWD/.libs`. Isn't that clearer, to show that there is no previous value of DYLD_LIBRARY_PATH that affects the build?
