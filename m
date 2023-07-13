From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 13 Jul 2023 22:16:35 +0000
Message-ID: <237439.rc1263099709@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1262988134@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1262988134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1263099709
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/file-structure.chapter.md b/doc/contributing/file-structure.chapter.md
> @@ -0,0 +1,24 @@
> [...]
> +Nixpkgs is roughly organized in the following structure:
> +
> +- `doc`: Sources and infrastructure for this manual, see also [](#chap-contributing)
> +- `lib`: Library functions and inlined sources for [](#part-lib)
> +- `nixos`: NixOS, see the [Development section in the NixOS manual](https://nixos.org/nixos/manual/#ch-development)
> +- `pkgs`: Entry-points, packages, builders
> +  - `top-level`: Entrypoints, package set aggregations
> +    - `impure.nix`, `default.nix`, `config.nix`: Root entry-point (`import <nixpkgs>`) function definition

Neither is `default.nix` nor `impure.nix` actually, only the `default.nix` in the Nixpkgs root is the actual entry-point. But the description says that it's not the entry-point itself, but rather the function definition of it, which these three files are involved with defining. Roughly, `impure.nix` for impure argument defaults, `default.nix` for the result of the function, `config.nix` to validate the `config` argument.
