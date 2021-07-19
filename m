From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Mon, 19 Jul 2021 13:15:14 +0000
Message-ID: <129289.rc672286513@nixpkgs.nixlore.dev>
In-Reply-To: <129289.rc663967264@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev> <129289.rc663967264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#discussion_r672286513
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -38,13 +38,31 @@
> [...]
>      (if useLLVM then "perf-cross" else "perf-cross-ncg")
>  
> +, #  Whether to build sphinx documentation.
> +  enableDocs ? (
> +    # Docs disabled for musl and cross because it's a large task to keep
> +    # all `sphinx` dependencies building in those environments.
> +    # `sphinx` pullls in among others:
> +    # Ruby, Python, Perl, Rust, OpenGL, Xorg, gtk, LLVM.

Sphinx definitely pulls in musl-based builds of the big stuff when put into `nativeBuildInputs`.

With `enableDocs = true;`:

```
# NIX_PATH=nixpkgs=. nix-build --no-out-link -A pkgsMusl.haskell.compiler.ghc8104
these derivations will be built:
  /nix/store/dqb7wllys8fi4c05kayp7vis7q7sqyv5-rustc-1.52.1.drv
  /nix/store/c8dhv4bza2b3sgfxnsgyw4c4mmpyg2hf-cargo-1.52.1.drv
  /nix/store/0191j4bjc3wqgzw5wwb4rsjlnj9qj5fs-cargo-check-hook.sh.drv
  /nix/store/0w4ccsgzvm1hjxh2paq929jwmr28a016-python3.8-hypothesis-6.14.0.drv
  /nix/store/22a6r5zcprs7ripgmph3ww9nlb22aj3w-glib-2.68.2.drv
  /nix/store/ch2l8i5m59dkrzh493pl7nl8ipsbj8a9-cargo-build-hook.sh.drv
  /nix/store/d8h8yax5hx51pr6zdka7kf20ar8b8s0f-cargo-c-0.8.1.drv
  /nix/store/3xqxbjv3hjjhkjqclcz86i945lk0xbwb-rav1e-0.4.1.drv
  /nix/store/z39qinmxgsr8y0h53mvm9z1yym8rkb4x-python3.8-chardet-4.0.0.drv
  /nix/store/4ybzkp5mr8gq32fxb8844kyh57a509di-python3.8-requests-2.25.1.drv
  /nix/store/c03b857b2sjf4r8ww22ibpm5bk5b6skq-fontforge-20201107.drv
  /nix/store/hl4bc00gx82pyp2d03bmijbkhs390zkh-dejavu-fonts-full-2.37.drv
  /nix/store/87vvdnk0419cs3mmjivyqjrqm3vf681s-dejavu-fonts-minimal-2.37.drv
  /nix/store/j9nn88akwhczqj3ld826xw2c4fgi2mcn-fontconfig-2.13.92.drv
  /nix/store/rjkz68g7w2b6z0i7hdnjyskkq6jn7ks9-cairo-1.16.0.drv
  /nix/store/jc7gnc7hi0vfm580l15pb5ik5bhqzycf-absolute_gir_path.patch.drv
  /nix/store/bbsdxnx2a9mv5p0vljrhvcf7dcf62v4g-gobject-introspection-1.68.0.drv
  /nix/store/akvj0gh18dkcs5yqza16ym3f8hqla5c5-harfbuzz-2.8.1.drv
  /nix/store/j7p5ygq1aj3yhs5xds156n7qa8982a0m-fonts.conf.drv
  /nix/store/rxnhk21hmfrhm1lfhn3yw8ckv5cc0x7d-libXft-2.3.3.drv
  /nix/store/d8h9p3dr36lwn42mvrhs7yjrv5zkf9yn-pango-1.48.4.drv
  /nix/store/fq7ky3d1s005nsr8vdrf59ybrcff9ipf-vala-0.52.2.drv
  /nix/store/w7qxqy20bhhi370xx1p482kf8yyxblmq-gdk-pixbuf-2.42.6.drv
  /nix/store/bl58hg9v5ni17wl5255n6gn8ryqn0ncr-librsvg-2.50.6.drv
  /nix/store/fhsvgbjgxaxxi3bvypsp2kbm4vpakrwl-libheif-1.12.0.drv
  /nix/store/idjyn2lxazwfv50zjjlwb7a39f5gczk9-djvulibre-3.5.28.drv
  /nix/store/dh9vh2mcp67yqy9jy30jlz67mxf8j8hm-imagemagick-7.1.0-0.drv
  /nix/store/rwknqkhd87phxq8iw1hz2kh983za44xi-python3.8-sphinx-4.0.2.drv
  /nix/store/79w1vxjxp3fj1asaz7aqi0lrk2gn6n7c-ghc-8.10.4.drv
```

Investigation:

`nix-store -q --tree $(NIX_PATH=nixpkgs=. nix-instantiate -A pkgsMusl.haskell.compiler.ghc8104)`

```
+---/nix/store/rwknqkhd87phxq8iw1hz2kh983za44xi-python3.8-sphinx-4.0.2.drv
    +---/nix/store/ck02h2ph9zsscw3cb59brn669hbzynfm-python3.8-sphinxcontrib-serializinghtml-1.1.5.drv
    |   +---/nix/store/bl58hg9v5ni17wl5255n6gn8ryqn0ncr-librsvg-2.50.6.drv
    |   |   +---/nix/store/dqb7wllys8fi4c05kayp7vis7q7sqyv5-rustc-1.52.1.drv
```

`nix-store -q --tree $(NIX_PATH=nixpkgs=. nix-instantiate -A haskell.compiler.ghc8104)`

```
        +---/nix/store/pr7m6hbnn9xhcwmq1mnxcygnm06qkfgk-librsvg-2.50.6.drv
```

Diffing those two librsvg derivations:

`nix-diff /nix/store/pr7m6hbnn9xhcwmq1mnxcygnm06qkfgk-librsvg-2.50.6.drv /nix/store/bl58hg9v5ni17wl5255n6gn8ryqn0ncr-librsvg-2.50.6.drv`

```
        • The input named `bootstrap-stage0-binutils-wrapper-` differs
          - /nix/store/pmvn7qs31f8fwl04w6qdrzb6kqsjizbg-bootstrap-stage0-binutils-wrapper-.drv:{out}
          + /nix/store/fz2w0rj4rvmbny1hrz8hc0hlhjahffrs-bootstrap-stage0-binutils-wrapper-.drv:{out}
          • The builders do not match
              - /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin/bash
              + /nix/store/5b7a4ynm23gm375q1fzbsh4sqc806864-bootstrap-tools/bin/bash
          • The set of input names do not match:
              - bootstrap-stage0-glibc-bootstrap
              + bootstrap-stage0-musl-bootstrap
```

`glibc-bootstrap` vs `musl-bootstrap` in here.
