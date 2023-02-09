From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vifm: fix `:help` by pulling in `perl` to build depends
Date: Thu, 09 Feb 2023 07:47:41 +0000
Message-ID: <215272.rc1101083427@nixpkgs.nixlore.dev>
In-Reply-To: <215272.rc1100817252@nixpkgs.nixlore.dev>
References: <215272@nixpkgs.nixlore.dev> <215272.rc1100817252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215272#discussion_r1101083427
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/vifm/default.nix b/pkgs/applications/file-managers/vifm/default.nix
> @@ -17,9 +18,14 @@ in stdenv.mkDerivation rec {
>      sha256 = "sha256-j+KBPr3Mz+ma7OArBdYqIJkVJdRrDM+67Dr2FMZlVog=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config makeWrapper ];
> +  nativeBuildInputs = [ perl pkg-config makeWrapper ];
>    buildInputs = [ ncurses libX11 util-linux file which groff ];

If we consider a cross-compilation case (`--build=x86_64-linux` `--host=riscv64-linux`). There can be two uses of `perl` in the derivation:
- use at build time: needs to run on `x86_64-linux`, exposed via `nativeBuildInputs` (or `depsBuild*` for cross-compilers themselves)
- use at run time: needs to run on `riscv64-linux`, exposed via `buildInputs` (or `depsHost*` for cross-compilers themselves)

`src/helpztags` is used at build time. Thus `perl` is pulled into `nativeBuidInputs`. Note that `patchShebangs` also uses `--build` to use build-time `perl`.

It probably does not matter much as `vifm` does not cross-compile as is anyway and files as:
```
$ nix build --no-link nixpkgs#pkgsCross.riscv64.vifm
...
  GEN      ../data/vifm-help.txt
 /<<NIX>>/coreutils-9.1/bin/mkdir -p '/<<NIX>>/vifm-riscv64-unknown-linux-gnu-0.12.1/share/vifm'
 /<<NIX>>/coreutils-9.1/bin/install -c -m 644 ./../data/vifm-help.txt '/<<NIX>>/vifm-riscv64-unknown-linux-gnu-0.12.1/share/vifm'
/<<NIX>>/coreutils-9.1/bin/install: cannot stat './../data/vifm-help.txt': No such file or directory
```
