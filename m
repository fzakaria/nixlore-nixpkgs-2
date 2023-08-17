From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] texlive: change TeX Live packages into attribute sets instead of lists
Date: Thu, 17 Aug 2023 20:42:21 +0000
Message-ID: <249803.rc1297718752@nixpkgs.nixlore.dev>
In-Reply-To: <249803.patch.9dc5bdc17cbf@nixpkgs.nixlore.dev>
References: <249803@nixpkgs.nixlore.dev> <249803.patch.9dc5bdc17cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803#discussion_r1297718752
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -0,0 +1,187 @@
> [...]
> +  meta = {
> +    license = map (x: lib.licenses.${x}) license;
> +    # TeX Live packages should not be installed directly into the user profile
> +    outputsToInstall = [ ];
> +  };
> +
> +  # emulate the outputSpecified attribute
> +  metaSpecified = meta // { outputSpecified = true; };

![image](https://github.com/NixOS/nixpkgs/assets/1962985/2f319cb6-fb8d-4159-87db-f01530046e61)

This doesn't pass CI! Interesting quirk of `meta`. So I have to smuggle `meta.outputSpecified` *outside* of the derivation (or in `passthru`, if that works).
