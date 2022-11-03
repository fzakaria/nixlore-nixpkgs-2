From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensile: init at 4.34.0-5.3.1
Date: Thu, 03 Nov 2022 13:58:11 +0000
Message-ID: <197719.rc1012938004@nixpkgs.nixlore.dev>
In-Reply-To: <197719.patch.bb2286f2d83b@nixpkgs.nixlore.dev>
References: <197719@nixpkgs.nixlore.dev> <197719.patch.bb2286f2d83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197719#discussion_r1012938004
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tensile/default.nix b/pkgs/development/libraries/tensile/default.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, buildPythonPackage
> +, pyyaml
> +, msgpack
> +, pandas
> +, rocmVersion ? "5.3.1" # Tensile depends on specific ROCm versions per-release

IMHO just use `rocm.version`, then users can just override by passing a newer rocm.
