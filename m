From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: backport fix for static linking
Date: Wed, 25 Jan 2023 12:53:25 +0000
Message-ID: <212540.rc1086601924@nixpkgs.nixlore.dev>
In-Reply-To: <212540.rc1086456797@nixpkgs.nixlore.dev>
References: <212540@nixpkgs.nixlore.dev> <212540.rc1086456797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212540#discussion_r1086601924
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
> @@ -31,7 +32,7 @@ in
>  assert xarSupport -> libxml2 != null;
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "libarchive";
> -  version = "3.6.2";
> +  version = "3.6.2";   # please drop the patch at the bottom of the file when bumping

Since patch is conditional, and has to be at the bottom (or top) of the file in order to avoid rebuilds, I'm willing to bet that without this comment or an `assert`, whoever bumps the version forgets to drop the patch, and then we're right back where we started with static builds being broken...
