From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch: allow empty hash
Date: Mon, 25 Oct 2021 12:32:21 +0000
Message-ID: <122543.rc735552034@nixpkgs.nixlore.dev>
In-Reply-To: <122543.patch.4562dd6e5471@nixpkgs.nixlore.dev>
References: <122543@nixpkgs.nixlore.dev> <122543.patch.4562dd6e5471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122543#discussion_r735552034
X-GitHub-Login: SuperSandro2000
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

I am not sure why the name was derived from the sha256. Maybe that was before the sandbox existed? https://github.com/NixOS/nixpkgs/commit/137eae0b55949bcfd6a2f4ba12964db8bdfae954

Does that cause issues on none sandbox in parallel? Maybe we should generate a random tempfile instead?
