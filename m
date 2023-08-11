From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pynndescent: 0.5.8 -> 0.5.10
Date: Fri, 11 Aug 2023 15:55:00 +0000
Message-ID: <248481.rc1291534006@nixpkgs.nixlore.dev>
In-Reply-To: <248481.rc1291059790@nixpkgs.nixlore.dev>
References: <248481@nixpkgs.nixlore.dev> <248481.rc1291059790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248481#discussion_r1291534006
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynndescent/default.nix b/pkgs/development/python-modules/pynndescent/default.nix
> @@ -14,27 +13,21 @@
> [...]
> -    (fetchpatch {
> -      url = "https://github.com/lmcinnes/pynndescent/commit/e56b92776a4a05f2dabb80d25479bd37e7ebd88e.patch";
> -      hash = "sha256-zVTaW4syGEHh2HAGPyBN3YXqUGe55v/LxKLX/zjXT5Y=";
> -    })
> -  ];
> +  postPatch = ''
> +    # fix scipy 1.11 compat
> +    substituteInPlace pynndescent/tests/test_distances.py \

done.
Thanks for your review!
