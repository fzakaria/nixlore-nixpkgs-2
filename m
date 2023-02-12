From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 16:09:54 +0000
Message-ID: <209870.rc1103828913@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1093794514@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1093794514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1103828913
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
> @@ -267,6 +267,7 @@ stdenv.mkDerivation ({
>    passthru = {
>      inherit langC langCC langObjC langObjCpp langAda langFortran langGo langD version;
>      isGNU = true;
> +    isFromBootstrapFiles = false;

Unfortunately the `gcc` expressions for the different versions share very little code; I don't think there is any way to set a `passthru` value for every version of gcc without touching every single file, is there?   Maybe I missed it.
