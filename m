From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch: allow empty hash
Date: Mon, 20 Dec 2021 12:03:42 +0000
Message-ID: <122543.rc772309975@nixpkgs.nixlore.dev>
In-Reply-To: <122543.rc735552034@nixpkgs.nixlore.dev>
References: <122543@nixpkgs.nixlore.dev> <122543.rc735552034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122543#discussion_r772309975
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -9,15 +9,18 @@ let
> [...]
> -let
> -  # Make base-64 encoded SRI hash filename-safe using RFC 4648 §5
> -  tmpname = lib.replaceStrings [ "+" "/" "=" ] [ "-" "_" "" ] args.sha256;
> -in
>  fetchurl ({
>    postFetch = ''
> -    tmpfile="$TMPDIR/${tmpname}"
> +    tmpfile="$TMPDIR/patch"

Nix always creates a fresh TMPDIR, regardless of whether the build is properly sandboxed. (And I suppose nix-shell may also be an exception)

Regardless, this could even use a relative path, because the working directory is also temporary.
