From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 00:05:33 +0000
Message-ID: <213222.rc1090083191@nixpkgs.nixlore.dev>
In-Reply-To: <213222.patch.5084ca9d5bce@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.patch.5084ca9d5bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090083191
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/sail-riscv/default.nix b/pkgs/applications/virtualization/sail-riscv/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +
> +stdenv.mkDerivation rec {
> +  pname = "sail-riscv";
> +  version = "0.5";
> +
> +  nativeBuildInputs = with ocamlPackages; [ sail ocamlbuild findlib ncurses ocaml zlib.dev z3 ];

No need to use `zlib.dev` here, `zlib` is enough, stdenv automatically selects the correct output. Also only compilers/tools should reside in `nativeBuildInputs`, libraries should be in `buildInputs`. You may set `strictDeps = true;` to make sure everything is correctly located.
