From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spago: 0.20.0 -> 0.20.1
Date: Thu, 22 Apr 2021 04:01:46 +0000
Message-ID: <120061.rc618064040@nixpkgs.nixlore.dev>
In-Reply-To: <120061.rc618057540@nixpkgs.nixlore.dev>
References: <120061@nixpkgs.nixlore.dev> <120061.rc618057540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120061#discussion_r618064040
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/purescript/spago/spago.nix b/pkgs/development/tools/purescript/spago/spago.nix
> @@ -1,39 +1,40 @@
> [...]
> -    turtle unliftio unordered-containers utf8-string vector versions
> -    with-utf8 zlib
> +    file-embed filepath foldl fsnotify generic-lens Glob http-client
> +    http-conduit http-types lens-family-core megaparsec mtl network-uri
> +    open-browser optparse-applicative prettyprinter process retry rio
> +    rio-orphans safe semver-range stm stringsearch tar template-haskell
> +    temporary text time transformers turtle unliftio
> +    unordered-containers utf8-string versions with-utf8 zlib

Yeah, sorry about this.

This should just be a generated file, but it is being generated with an older version of `cabal2nix`, so it doesn't have the fix for `stdenv.lib`.  I had to do that by hand, which made this a little messy.

The generation process for this file could be cleaned up a bit, but it is out of scope for this simple bump PR.
