From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blspy: unbreak
Date: Tue, 02 Nov 2021 17:45:49 +0000
Message-ID: <144230.rc741331699@nixpkgs.nixlore.dev>
In-Reply-To: <144230.rc741286298@nixpkgs.nixlore.dev>
References: <144230@nixpkgs.nixlore.dev> <144230.rc741286298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144230#discussion_r741331699
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blspy/default.nix b/pkgs/development/python-modules/blspy/default.nix
> @@ -40,6 +41,12 @@ buildPythonPackage rec {
>          fetchSubmodules = true;
>        };
>      })
> +
> +    # https://github.com/Chia-Network/bls-signatures/issues/286
> +    (fetchpatch {
> +      url = "https://github.com/Chia-Network/bls-signatures/commit/797241e9dae1c164c862cbdb38c865d4b124a601.patch";

I guess I'm suggesting that the PR ref should be in there as well
```suggestion
      url = "https://github.com/Chia-Network/bls-signatures/pull/287/commits/797241e9dae1c164c862cbdb38c865d4b124a601.patch";
```
