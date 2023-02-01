From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 22:01:53 +0000
Message-ID: <209870.rc1093777192@nixpkgs.nixlore.dev>
In-Reply-To: <209870.r1279925010@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.r1279925010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1093777192
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -108,6 +108,7 @@ stdenv.mkDerivation {
>    outputs = [ "out" ] ++ optionals propagateDoc ([ "man" ] ++ optional (bintools ? info) "info");
>  
>    passthru = {
> +    inherit (bintools.passthru) isFromBootstrapFiles;

Same as for `cc-wrapper`: It's very confusing to see `isFromBootstrapFiles` for a wrapper as there is ambiguity between `binutils` itself and other pieces it pulls in like dynamic linker,
