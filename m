From: "avh4" <avh4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elm-format: 0.8.4 -> 0.8.5
Date: Tue, 09 Feb 2021 09:02:52 +0000
Message-ID: <112457.rc572705251@nixpkgs.nixlore.dev>
In-Reply-To: <112457.rc572702906@nixpkgs.nixlore.dev>
References: <112457@nixpkgs.nixlore.dev> <112457.rc572702906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112457#discussion_r572705251
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/avh4-lib.nix b/pkgs/development/compilers/elm/packages/avh4-lib.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.0.0.1";
> +  src = fetchgit {
> +    url = "https://github.com/avh4/elm-format";
> +    sha256 = "0bcjkcs1dy1csz0mpk7d4b5wf93fsj9p86x8fp42mb0pipdd0bh6";
> +    rev = "80f15d85ee71e1663c9b53903f2b5b2aa444a3be";
> +    fetchSubmodules = true;
> +  };
> +  postUnpack = "sourceRoot+=/avh4-lib; echo source root reset to $sourceRoot";

This is building a haskell library that's in a folder within the git repo.  This whole file was generated via `cabal2nix --no-haddock https://github.com/avh4/elm-format --revision "0.8.5" --subpath avh4-lib`
