From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Package.pygatt: fix cross compilation
Date: Sun, 12 Feb 2023 07:06:47 +0000
Message-ID: <200271.rc1103747100@nixpkgs.nixlore.dev>
In-Reply-To: <200271.rc1027337869@nixpkgs.nixlore.dev>
References: <200271@nixpkgs.nixlore.dev> <200271.rc1027337869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200271#discussion_r1103747100
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygatt/default.nix b/pkgs/development/python-modules/pygatt/default.nix
> @@ -29,9 +29,12 @@ buildPythonPackage rec {
> [...]
>  
> +  nativeBuildInputs = [
> +    nose
> +  ];
> +
>    checkInputs = [
>      mock
> -    nose

I had a deeper look into the python build system and I understand now the issue. Fixing it upstream would be the right fix, but the fix on derivation side is not ugly. I added a comment, which explains the issue for cross compilation.
