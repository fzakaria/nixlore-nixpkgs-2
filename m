From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add OCaml packages
Date: Thu, 26 Aug 2021 11:56:27 +0000
Message-ID: <134657.rc696558302@nixpkgs.nixlore.dev>
In-Reply-To: <134657.patch.3d3d421f5889@nixpkgs.nixlore.dev>
References: <134657@nixpkgs.nixlore.dev> <134657.patch.3d3d421f5889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134657#discussion_r696558302
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/chacha/default.nix b/pkgs/development/ocaml-modules/chacha/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +, fetchurl
> +, ocaml
> +
> +, alcotest
> +, cstruct
> +, mirage-crypto
> +
> +, withFreestanding ? false

`chacha` needs `pkg-config` as a `nativeBuildInput` (at least if we're building with freestanding support).

Also `freestranding/cflags.sh` overwrites `PKG_CONFIG_PATH` which needs to be patched out. As said, `ocaml-freestanding` support is not necessary, but as things stand building with freestanding support just silently fails.
