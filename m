From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.transformers: 4.4.2 -> 4.12.2
Date: Wed, 03 Nov 2021 16:20:15 +0000
Message-ID: <144269.rc742113408@nixpkgs.nixlore.dev>
In-Reply-To: <144269.patch.c4817b912819@nixpkgs.nixlore.dev>
References: <144269@nixpkgs.nixlore.dev> <144269.patch.c4817b912819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144269#discussion_r742113408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy-transformers/default.nix b/pkgs/development/python-modules/spacy-transformers/default.nix
> @@ -21,6 +21,10 @@ buildPythonPackage rec {
>      sha256 = "b84c195dc21a28582579dea3f76c90222e29ee0d99b6adf38ade75646ed2746e";
>    };
> 
> +  postPatch = ''
> +    sed -i 's/transformers>=3.4.0,<4.12.0/transformers/' setup.cfg

This should use substituteInPlace
