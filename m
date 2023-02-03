From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.riscof: init 1.25.2
Date: Fri, 03 Feb 2023 01:29:19 +0000
Message-ID: <213832.rc1095256169@nixpkgs.nixlore.dev>
In-Reply-To: <213832.patch.6f2d5c582b48@nixpkgs.nixlore.dev>
References: <213832@nixpkgs.nixlore.dev> <213832.patch.6f2d5c582b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213832#discussion_r1095256169
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/sail-riscv/default.nix b/pkgs/applications/virtualization/sail-riscv/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "sail-riscv";
> +  version = "0.5";
> +
> +  nativeBuildInputs = with ocamlPackages; [ ocamlbuild findlib ocaml z3 ];
> +  buildInputs = with ocamlPackages; [ sail zlib ];
> +
> +  prePatch = "rm -r prover_snapshots";

Multiline strings are more readable.
```suggestion
  prePatch = ''
    rm -r prover_snapshots
  '';
```
