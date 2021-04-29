From: "axelf4" <axelf4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gurobi: 8.1.0 -> 9.1.2
Date: Thu, 29 Apr 2021 07:13:23 +0000
Message-ID: <120525.rc622789309@nixpkgs.nixlore.dev>
In-Reply-To: <120525.rc621169335@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev> <120525.rc621169335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525#discussion_r622789309
X-GitHub-Login: axelf4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gurobipy/linux.nix b/pkgs/development/python-modules/gurobipy/linux.nix
> @@ -1,19 +1,19 @@
> -{ fetchurl, python }:
> +{ lib, fetchurl, python }:
>  assert with python.pkgs; isPy27 || isPy36 || isPy37 || isPy38 || isPy39;

I thought it was good practice to add since `setup.py` defines those as the compatible versions, but now I realize that `setup.py` when run performs that check already, so I will remove it.
