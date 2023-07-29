From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDictsChromium: init at 115.0.5790.170
Date: Sat, 29 Jul 2023 16:44:05 +0000
Message-ID: <238805.rc1278341044@nixpkgs.nixlore.dev>
In-Reply-To: <238805.r1553331555@nixpkgs.nixlore.dev>
References: <238805@nixpkgs.nixlore.dev> <238805.r1553331555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238805#discussion_r1278341044
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -289,6 +289,39 @@ let
> [...]
> +  mkDictFromChromium = { shortName, dictFileName, shortDescription }:
> +    stdenv.mkDerivation {
> +      pname = "hunspell-dict-${shortName}-chromium";
> +      version = "unstable-2023-03-08";
> +
> +      src = fetchgit {
> +        url = "https://chromium.googlesource.com/chromium/deps/hunspell_dictionaries";
> +        rev = "9e69c1c61ef631fa6406cf54887ff01de2dc6b49";

Hm, I don't like hard coded Git revisions but Google doesn't really make it possible to avoid this... :o
My main issue with hard coded revisions is bitrot (when / in which intervals to update and how to get notified of new versions).
Could we maybe add an update script that picks a version based on the current stable version of Chromium that OfBorg could use to open PRs (not sure if that works but I guess it should)?
The easiest solution would probably be to reuse `pkgs/applications/networking/browsers/chromium/upstream-info.json` but there's already so much in there that it might get too out of hand - we should at least have automatic CI tests for this then.
Anyway, this is only a suggestion.
