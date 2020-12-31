From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Start to break up static overlay
Date: Thu, 31 Dec 2020 20:33:13 +0000
Message-ID: <107238.rc550686819@nixpkgs.nixlore.dev>
In-Reply-To: <107238.rc546455066@nixpkgs.nixlore.dev>
References: <107238@nixpkgs.nixlore.dev> <107238.rc546455066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107238#discussion_r550686819
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -2,7 +2,7 @@
>  , fetchFromGitHub, fetchurl, zlib, autoreconfHook, gettext
>  # Enabling all targets increases output size to a multiple.
>  , withAllTargets ? false, libbfd, libopcodes
> -, enableShared ? true
> +, enableShared ? !stdenv.hostPlatform.isStatic

This one is really about the libs ld itself uses, not target platform stuff --- `hostPlatform` from my sed is actually correct --- so I think it's OK?
