From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: expose libc/c++ stdlib header at runtime
Date: Tue, 18 Aug 2020 06:16:06 +0000
Message-ID: <95733.rc471937922@nixpkgs.nixlore.dev>
In-Reply-To: <95733.patch.11cb98c87343@nixpkgs.nixlore.dev>
References: <95733@nixpkgs.nixlore.dev> <95733.patch.11cb98c87343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95733#discussion_r471937922
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -308,11 +308,14 @@ stdenv.mkDerivation {
> [...]
> +                      || (isClang && !(stdenv.targetPlatform.useLLVM or false) && gccForLibs.langCC or false)
> +                      || (isGNU && cc.langCC or false)) ''
>        touch "$out/nix-support/libcxx-cxxflags"
>        touch "$out/nix-support/libcxx-ldflags"
>      ''
> -    + optionalString (libcxx == null && (isClang && !(stdenv.targetPlatform.useLLVM or false) && gccForLibs.langCC or false)) ''
> +    + optionalString (libcxx == null
> +                      && (isClang && !(stdenv.targetPlatform.useLLVM or false) && gccForLibs.langCC or false)) ''

These changes are only cosmetics to make them fit into the github review window.
