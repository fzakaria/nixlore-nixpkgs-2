From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2020-08-24 -> 2020-09-14 and some clean-up
Date: Mon, 14 Sep 2020 13:25:46 +0000
Message-ID: <97444.rc487909936@nixpkgs.nixlore.dev>
In-Reply-To: <97444.patch.e6f871ce75d6@nixpkgs.nixlore.dev>
References: <97444@nixpkgs.nixlore.dev> <97444.patch.e6f871ce75d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97444#discussion_r487909936
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/generic.nix b/pkgs/development/tools/rust/rust-analyzer/generic.nix
> @@ -1,11 +1,12 @@
> -{ lib, stdenv, fetchFromGitHub, rustPlatform, darwin
> -, useJemalloc ? false
> -, doCheck ? true
> -
>  # Version specific args
> -, rev, version, sha256, cargoSha256 }:
> +{ rev, version, sha256, cargoSha256, ... }@args:

Is it necessary to split the arguments? Looking at the output of `rg -B3 '@args'`, it doesn't look like a common pattern in nixpkgs.
