From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fairscale: remove python ref to ninja
Date: Sun, 16 Jul 2023 09:47:20 +0000
Message-ID: <243773.rc1264650942@nixpkgs.nixlore.dev>
In-Reply-To: <243773.patch.8383d6bc5f37@nixpkgs.nixlore.dev>
References: <243773@nixpkgs.nixlore.dev> <243773.patch.8383d6bc5f37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243773#discussion_r1264650942
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fairscale/default.nix b/pkgs/development/python-modules/fairscale/default.nix
> @@ -30,10 +30,13 @@ buildPythonPackage {
>      hash = "sha256-L2Rl/qL6l0OLAofygzJBGQdp/2ZrgDFarwZRjyAR3dw=";
>    };
>  
> +  # setup.py dependends on ninja python dependency, but we have the binary in nixpkgs
> +  preBuild = ''

Nit: I more often see this in `postPatch` since I view it as fixing up the source code for nixpkgs.
