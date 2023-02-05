From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Sun, 05 Feb 2023 11:56:42 +0000
Message-ID: <213832.rc1096672078@nixpkgs.nixlore.dev>
In-Reply-To: <213832.patch.6f2d5c582b48@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.patch.6f2d5c582b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1096672078
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/sail-riscv/default.nix b/pkgs/applications/virtualization/sail-riscv/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    owner = "riscv";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-7PZNNUMaCZEBf0lOCqkquewRgZPooBOjIbGF7JlLnEo=";
> +  };
> +
> +  nativeBuildInputs = with ocamlPackages; [ ocamlbuild findlib ocaml z3 ];
> +  buildInputs = with ocamlPackages; [ sail zlib ];

`sail` should be in `nativeBuildInputs` if used as a build time tool, please set `strictDeps = true;`.
