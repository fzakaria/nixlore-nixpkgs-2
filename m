From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspellDictsChromium: init at 115.0.5790.170
Date: Sun, 30 Jul 2023 13:13:54 +0000
Message-ID: <238805.rc1278566472@nixpkgs.nixlore.dev>
In-Reply-To: <238805.rc1278341044@nixpkgs.nixlore.dev>
References: <238805@nixpkgs.nixlore.dev> <238805.rc1278341044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238805#discussion_r1278566472
X-GitHub-Login: networkException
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

I included an update script that updates to the version mentioned in the latest chromium version.

This currently doesn't consider changes to `dictFileName`
