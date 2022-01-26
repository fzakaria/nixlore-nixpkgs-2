From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Wed, 26 Jan 2022 06:22:14 +0000
Message-ID: <156808.rc792340647@nixpkgs.nixlore.dev>
In-Reply-To: <156808.r863143588@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev> <156808.r863143588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#discussion_r792340647
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/objax/default.nix b/pkgs/development/python-modules/objax/default.nix
> @@ -21,16 +21,22 @@ buildPythonPackage rec {
>      sha256 = "09gm61ghn5mi92q5mhx22mcv6aa6z78jsrnfar1hd3nwwyn9dq42";
>    };
>  
> +  # jaxlib never goes in propagatedBuildInputs since users may choose different
> +  # jaxlib versions for different hardware support, eg. CPU, GPU, TPU.
> +  patchPhase = ''

postPatch
