From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywb: Init at 2.7.4
Date: Mon, 07 Aug 2023 23:31:17 +0000
Message-ID: <189950.rc1286462112@nixpkgs.nixlore.dev>
In-Reply-To: <189950.patch.74047d4fd916@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev> <189950.patch.74047d4fd916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1286462112
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pywb/default.nix b/pkgs/tools/misc/pywb/default.nix
> @@ -0,0 +1,207 @@
> +{ lib, fetchFromGitHub, python39, stdenv }:
> +
> +with lib;
> +
> +let
> +  python = python39.override {

Are all of these specific version overrides required? Please try to [relax](https://nixos.org/manual/nixpkgs/stable/#using-pythonrelaxdepshook) the pywb requirements instead, or provide a comment justifying all the package versions.

If not, consider creating all the packages inside the `let ... in`, and remove the python39 override. That allows you to remove the `with python.pkgs;` below
