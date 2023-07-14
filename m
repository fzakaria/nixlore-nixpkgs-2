From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Fri, 14 Jul 2023 14:45:30 +0000
Message-ID: <237439.rc1263821818@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1262988134@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1262988134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1263821818
X-GitHub-Login: roberth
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

`pkgs/top-level/default.nix` has been recommended as an entrypoint with fewer eval impurities, but perhaps only informally.

`config.nix` may be involved in the implementation of the entrypoint-function, but so is `stage.nix` or basically anything. So `config.nix` is not special in this regard. What is the difference between a dependency like `config.nix` or `lib.evalModules` or `stage.nix` which are equally necessary for the entrypoint to work? Without any of those, you don't get anything from the entrypoint.
