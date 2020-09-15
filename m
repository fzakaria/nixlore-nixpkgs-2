From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2020-08-24 -> 2020-09-14 and some clean-up
Date: Tue, 15 Sep 2020 17:52:37 +0000
Message-ID: <97444.rc488857242@nixpkgs.nixlore.dev>
In-Reply-To: <97444.rc488663005@nixpkgs.nixlore.dev>
References: <97444@nixpkgs.nixlore.dev> <97444.rc488663005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97444#discussion_r488857242
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/generic.nix b/pkgs/development/tools/rust/rust-analyzer/generic.nix
> @@ -1,9 +1,10 @@
> [...]
>  # Version specific args
> -, rev, version, sha256, cargoSha256 }:
> +{ rev, version, sha256, cargoSha256 }:
> +
> +{ lib, stdenv, fetchFromGitHub, rustPlatform, darwin, cmake
> +, useMimalloc ? false
> +, doCheck ? true
> +}:

Is it necessary? Some are just extracted version related parameters, while others are passed through `callPackages` which can be overrided. It's not expected to directly configure rev, version and hashes like other packages in nixpkgs.
