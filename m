From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tqdm: allow disabling Pandas
Date: Mon, 08 Nov 2021 00:20:12 +0000
Message-ID: <144917.rc744340758@nixpkgs.nixlore.dev>
In-Reply-To: <144917.rc744340489@nixpkgs.nixlore.dev>
References: <144917@nixpkgs.nixlore.dev> <144917.rc744340489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144917#discussion_r744340758
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tqdm/default.nix b/pkgs/development/python-modules/tqdm/default.nix
> @@ -35,7 +38,7 @@ buildPythonPackage rec {
>      tkinter
>    ] ++
>      # pandas is not supported on i686 or risc-v
> -    lib.optional (!stdenv.isi686 && !stdenv.hostPlatform.isRiscV) pandas;
> +    lib.optional (usePandas && !stdenv.isi686 && !stdenv.hostPlatform.isRiscV) pandas;

Yeah:

```console
$ nix-store --query --requisites $(nix-build -A python3Packages.tqdm)
/nix/store/0z7sqj4pilbqyp45ix5b0mdgn9xlb024-libunistring-0.9.10
/nix/store/r5sjd57x0r07bwgipryaxqdkx1gglhiy-libidn2-2.3.2
/nix/store/2zchy9mdx3kk166i98cx5sriq2c1bdsn-glibc-2.33-55
/nix/store/1nmwc128408gsxb7yb3vzi0jrz0f50hh-openssl-1.1.1l
/nix/store/6kgfmzx90c1a6afqnbkz6qprkzss476k-mime-types-9
/nix/store/h22cdxm1252slxvb3qyfx1lnn85x5f0c-ncurses-6.2
/nix/store/7r1qwvpp81jbzbfdnijgvyw07p9czn5n-readline-6.3p08
/nix/store/9g6x8809cxl364lqmyi2klj8yq6d595x-zlib-1.2.11
/nix/store/ag9m9wv69898f6a1gx3sl8hamqgva537-sqlite-3.36.0
/nix/store/cqxw1wmns125k11qvrl5zkyqn9gwk5nf-expat-2.4.1
/nix/store/g0gjppf876jkk2p54v5mg20xgizns662-tzdata-2021c
/nix/store/kb1d9l6gci5m8177y4033x4lf8rhg617-libffi-3.4.2
/nix/store/lzjl6yhharpivhryidds3a4a79x4i1gd-xz-5.2.5
/nix/store/phqa311klldrcbwid1i22dwnpfc9dnma-bash-5.1-p8
/nix/store/xn86zik66mnmdgnqmd1b7qpmn0wfyibs-gdbm-1.20
/nix/store/zgdh9yy7qgvksaanb27396i5zdcpnvc7-bzip2-1.0.6.0.2
/nix/store/8dxxjbiyxwkvh53q5kh6nydla2anacgi-python3-3.9.6
/nix/store/w0qncv94l1wjmg4w9iq2yps9w2cfcfpb-python3.9-tqdm-4.62.3
```
