From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Sun, 03 Apr 2022 14:46:41 +0000
Message-ID: <167016.rc841233384@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc841218236@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc841218236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841233384
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -0,0 +1,137 @@
> [...]
> +, pkgs
> +, stdenv
> +, cudaVersion
> +}:
> +
> +with lib;
> +
> +(makeScope pkgs.newScope (self: let

This is the standard way to create composible package sets and is used by all major package sets in Nixpkgs. At the bottom, you see `overrideScope'`. As a user, you can also easily override packages in the set recursively using this method.
