From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.shap: 0.41.0 -> 0.42.0; fix build
Date: Tue, 11 Jul 2023 11:38:14 +0000
Message-ID: <242776.rc1259609168@nixpkgs.nixlore.dev>
In-Reply-To: <242776.patch.e17146ced571@nixpkgs.nixlore.dev>
References: <242776@nixpkgs.nixlore.dev> <242776.patch.e17146ced571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242776#discussion_r1259609168
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slicer/default.nix b/pkgs/development/python-modules/slicer/default.nix
> @@ -11,13 +13,38 @@
> [...]
> +      hash = "sha256-jh/cbz7cx2ks6jMNh1gI1n5RS/OHBtSIDZRxUGyrl/I=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/interpretml/slicer/commit/d4bb09f136d7e1f64711633c16a37e7bee738696.patch";
> +      hash = "sha256-9rh99s4JWF4iKClZ19jvqSeRulL32xB5Use8PGkh/SA=";
> +    })
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/interpretml/slicer/pull/3.patch";

please use the commit, because the pull patch may not be stable
```suggestion
      url = "https://github.com/interpretml/slicer/commit/74b3683a5a7bd982f9eaaf8d8d665dfdaf2c6604.patch";
```
besides that, LGTM
