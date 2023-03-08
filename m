From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbacktrace: Add support for NIX_DEBUG_INFO_DIRS
Date: Wed, 08 Mar 2023 13:03:49 +0000
Message-ID: <207611.rc1129398228@nixpkgs.nixlore.dev>
In-Reply-To: <207611.patch.1e0384829d14@nixpkgs.nixlore.dev>
References: <207611@nixpkgs.nixlore.dev> <207611.patch.1e0384829d14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207611#discussion_r1129398228
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbacktrace/default.nix b/pkgs/development/libraries/libbacktrace/default.nix
> @@ -1,22 +1,52 @@
> [...]
> -let
> -  yesno = b: if b then "yes" else "no";
> -in stdenv.mkDerivation rec {
> +
> +stdenv.mkDerivation {
>    pname = "libbacktrace";
> -  version = "2020-05-13";
> +  version = "unstable-2022-12-16";

I think this version is intended to be stable.  I'm not sure exactly what to do about this as libbacktrace has weird version semantics: as the author said,

> This is version 1.0. It is likely that this will always be version 1.0.

I'm not entirely sure how to fit this into the nixpkgs versioning scheme, but `unstable` doesn't seem to be it.
