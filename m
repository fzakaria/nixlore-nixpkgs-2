From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Fri, 17 Sep 2021 15:17:36 +0000
Message-ID: <95536.c921879686@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-921879686
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An interesting further use case for this is discovering why a certain derivation is a build input:
```
$ nix-store -q --tree $(nix-build -A hello.inputDerivation)
/nix/store/67bf3xlwpd8c96y4rxsmnbsr761vysm4-hello-2.10
+---/nix/store/3x7dwzq014bblazs7kq20p9hyzz0qh8g-hello-2.10.tar.gz
+---/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
+---/nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23
|   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47
|   |   +---/nix/store/js5xyvpmw5x6n29b2cg6k0gh1nxaw98j-libidn2-2.3.2
|   |   |   +---/nix/store/7v6ck5q9f540qsni7pkc9pwk1yd9yygn-libunistring-0.9.10
|   |   |   |   +---/nix/store/7v6ck5q9f540qsni7pkc9pwk1yd9yygn-libunistring-0.9.10 [...]
|   |   |   +---/nix/store/js5xyvpmw5x6n29b2cg6k0gh1nxaw98j-libidn2-2.3.2 [...]
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   +---/nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23 [...]
+---/nix/store/r4bl79l2bdjawmr2rhhqvci56qh0fkvv-stdenv-linux
|   +---/nix/store/1570w56jrkvr90w9x158vyb5vahnk18v-coreutils-8.32
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/i0hmd3b0m5w501cdq1sx7ip19ba8mc26-attr-2.5.1
|   |   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   |   +---/nix/store/i0hmd3b0m5w501cdq1sx7ip19ba8mc26-attr-2.5.1 [...]
|   |   +---/nix/store/pni52adzp1cq83syj5wy1rgallv4nary-acl-2.3.1
|   |   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   |   +---/nix/store/i0hmd3b0m5w501cdq1sx7ip19ba8mc26-attr-2.5.1 [...]
|   |   |   +---/nix/store/pni52adzp1cq83syj5wy1rgallv4nary-acl-2.3.1 [...]
|   |   +---/nix/store/1570w56jrkvr90w9x158vyb5vahnk18v-coreutils-8.32 [...]
|   +---/nix/store/1i5y55x4b4m9qkx5dqbmr1r6bvrqbanw-multiple-outputs.sh
|   +---/nix/store/2wn093wbc6ps4brcsppxjd14vxvaa8a2-gawk-5.1.0
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/2wn093wbc6ps4brcsppxjd14vxvaa8a2-gawk-5.1.0 [...]
|   +---/nix/store/435paza0j48aa9vgvf6r2l12nrg4ld11-patchelf-0.12
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib
|   |       +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |       +---/nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib [...]
|   +---/nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23 [...]
|   +---/nix/store/v0slhpb2y3xa7gmv4q6gblkdk7n0f09j-gnugrep-3.6
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/6jr0k1iz0iv2y339qmbbs9hj1l1qif5y-pcre-8.44
|   |   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   |   +---/nix/store/6jr0k1iz0iv2y339qmbbs9hj1l1qif5y-pcre-8.44 [...]
|   |   +---/nix/store/v0slhpb2y3xa7gmv4q6gblkdk7n0f09j-gnugrep-3.6 [...]
|   +---/nix/store/4xs1xyj8728yvh9y5v6ji819kwgfy2fv-gcc-wrapper-10.3.0
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib [...]
|   |   +---/nix/store/1570w56jrkvr90w9x158vyb5vahnk18v-coreutils-8.32 [...]
|   |   +---/nix/store/1vb8jqkiw6scxn7ncjh1hw72hfnr2nr0-expand-response-params
|   |   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/6z35qvn00xrjvaznv9kfy8xddbbdz4gl-glibc-2.33-47-bin
|   |   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   |   +---/nix/store/6z35qvn00xrjvaznv9kfy8xddbbdz4gl-glibc-2.33-47-bin [...]
|   |   +---/nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23 [...]
|   |   +---/nix/store/iwd8ic5hhwdxn5dga0im55g5hjl270cd-glibc-2.33-47-dev
|   |   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   |   +---/nix/store/6z35qvn00xrjvaznv9kfy8xddbbdz4gl-glibc-2.33-47-bin [...]
|   |   |   +---/nix/store/ph2k4vnsa1zfxlckrmfg997byhbm0z17-linux-headers-5.12
|   |   +---/nix/store/29bjq5hw1qglybp1a5f3ij9gxc2fyf94-binutils-wrapper-2.35.1
|   |   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   |   +---/nix/store/1570w56jrkvr90w9x158vyb5vahnk18v-coreutils-8.32 [...]
|   |   |   +---/nix/store/1vb8jqkiw6scxn7ncjh1hw72hfnr2nr0-expand-response-params [...]
|   |   |   +---/nix/store/6z35qvn00xrjvaznv9kfy8xddbbdz4gl-glibc-2.33-47-bin [...]
|   |   |   +---/nix/store/dpjnjrqbgbm8a5wvi1hya01vd8wyvsq4-bash-4.4-p23 [...]
|   |   |   +---/nix/store/iwd8ic5hhwdxn5dga0im55g5hjl270cd-glibc-2.33-47-dev [...]
|   |   |   +---/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1
|   |   |   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   |   |   +---/nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib [...]
|   |   |   |   +---/nix/store/dc3r2nbhckwn41hq5vaxxbj7z0lqdwb1-zlib-1.2.11
|   |   |   |   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   |   |   +---/nix/store/v8imx1nvyz0hgvx9cbcmh6gp4ngw3ffj-binutils-2.35.1 [...]
|   |   |   +---/nix/store/29bjq5hw1qglybp1a5f3ij9gxc2fyf94-binutils-wrapper-2.35.1 [...]
|   |   +---/nix/store/dlni53myj53kx20pi4yhm7p68lw17b07-gcc-10.3.0
|   |   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   |   +---/nix/store/0kiykyrnrpfhmjwxwx89kxr20hmf5304-gcc-10.3.0-lib [...]
|   |   |   +---/nix/store/dc3r2nbhckwn41hq5vaxxbj7z0lqdwb1-zlib-1.2.11 [...]
|   |   |   +---/nix/store/iwd8ic5hhwdxn5dga0im55g5hjl270cd-glibc-2.33-47-dev [...]
|   |   |   +---/nix/store/dlni53myj53kx20pi4yhm7p68lw17b07-gcc-10.3.0 [...]
|   |   +---/nix/store/v0slhpb2y3xa7gmv4q6gblkdk7n0f09j-gnugrep-3.6 [...]
|   |   +---/nix/store/4xs1xyj8728yvh9y5v6ji819kwgfy2fv-gcc-wrapper-10.3.0 [...]
|   +---/nix/store/5bxrjkyvqmzn1p897652y3lwa9fxagpw-gnutar-1.34
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/pni52adzp1cq83syj5wy1rgallv4nary-acl-2.3.1 [...]
|   |   +---/nix/store/5bxrjkyvqmzn1p897652y3lwa9fxagpw-gnutar-1.34 [...]
|   +---/nix/store/7jk6k46f56rszzc1bxi8mdrvcw53pym4-xz-5.2.5-bin
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/nq5q61hm0r9y5f215nkmm1gjkmha8jkq-xz-5.2.5
|   |       +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |       +---/nix/store/nq5q61hm0r9y5f215nkmm1gjkmha8jkq-xz-5.2.5 [...]
|   +---/nix/store/8zxndz5ag0p6s526c2xyllhk1nrn4c3i-audit-tmpdir.sh
|   +---/nix/store/aicl3kwfnaizk45aygm8bviqv7lk0a16-patch-2.7.6
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/znbsgj80bhyd8clfy1k0k667nxqvxy7m-ed-1.17
|   |   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   |   +---/nix/store/znbsgj80bhyd8clfy1k0k667nxqvxy7m-ed-1.17 [...]
|   |   +---/nix/store/aicl3kwfnaizk45aygm8bviqv7lk0a16-patch-2.7.6 [...]
|   +---/nix/store/bnj8d7mvbkg3vdb07yz74yhl3g107qq5-patch-shebangs.sh
|   +---/nix/store/c8n9kcdddp9np665xz6ri61b383nxvz8-move-systemd-user-units.sh
|   +---/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
|   +---/nix/store/cl3qd985p1yxyfkj96v0hqxiy3w69xq5-compress-man-pages.sh
|   +---/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
|   +---/nix/store/gm2w08wwsa3vd500d8vq879s2lv65ldh-gnused-4.8
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/gm2w08wwsa3vd500d8vq879s2lv65ldh-gnused-4.8 [...]
|   +---/nix/store/h54dzwd7rdh2jlcv91424csl6d0ccgjy-strip.sh
|   +---/nix/store/ih2zkh2mbrx2c766ryk2i9hhlkly7snr-bzip2-1.0.6.0.2-bin
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/spymc49wl8fr71ysjiq3q0jivc7mbja9-bzip2-1.0.6.0.2
|   |       +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |       +---/nix/store/spymc49wl8fr71ysjiq3q0jivc7mbja9-bzip2-1.0.6.0.2 [...]
|   +---/nix/store/ihxk2vlm0vi7c4j3gpm084kbxvz6v585-findutils-4.8.0
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/1570w56jrkvr90w9x158vyb5vahnk18v-coreutils-8.32 [...]
|   |   +---/nix/store/ihxk2vlm0vi7c4j3gpm084kbxvz6v585-findutils-4.8.0 [...]
|   +---/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
|   +---/nix/store/kjx1mv85c5cgsrr4bwar22j7hbwj834m-diffutils-3.7
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/1570w56jrkvr90w9x158vyb5vahnk18v-coreutils-8.32 [...]
|   |   +---/nix/store/kjx1mv85c5cgsrr4bwar22j7hbwj834m-diffutils-3.7 [...]
|   +---/nix/store/kxw6q8v6isaqjm702d71n2421cxamq68-make-symlinks-relative.sh
|   +---/nix/store/liva1jnjdskrn57s42kfawr2zz66szzm-gzip-1.10
|   |   +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|   |   +---/nix/store/liva1jnjdskrn57s42kfawr2zz66szzm-gzip-1.10 [...]
|   +---/nix/store/mjjy30kxz775bhhi6j9phw81qh6dsbrf-move-docs.sh
|   +---/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
|   +---/nix/store/pr6nzbscdpg94yvr151lrif2kg0csx7b-reproducible-builds.sh
|   +---/nix/store/pvkiiw0mp1yx0b21b7k105yywccychgh-gnumake-4.3
|       +---/nix/store/9bh3986bpragfjmr32gay8p95k91q4gy-glibc-2.33-47 [...]
|       +---/nix/store/pvkiiw0mp1yx0b21b7k105yywccychgh-gnumake-4.3 [...]
+---/nix/store/67bf3xlwpd8c96y4rxsmnbsr761vysm4-hello-2.10 [...]
```

In comparison to `nix-store -q --tree $(nix-instantiate -A hello)`, this tree really only contains the packages needed for the build of that derivation, and is therefore also much smaller. Can also use

```
$ nix why-depends $(nix-build -A hello.inputDerivation) /nix/store/nq5q61hm0r9y5f215nkmm1gjkmha8jkq-xz-5.2.5
/nix/store/67bf3xlwpd8c96y4rxsmnbsr761vysm4-hello-2.10
╚═══/: …".declare -x stdenv="/nix/store/r4bl79l2bdjawmr2rhhqvci56qh0fkvv-stdenv-linux".declare -x strict…
    => /nix/store/r4bl79l2bdjawmr2rhhqvci56qh0fkvv-stdenv-linux
    ╚═══setup: …v7lk0a16-patch-2.7.6 /nix/store/7jk6k46f56rszzc1bxi8mdrvcw53pym4-xz-5.2.5-bin".defaultNativeBuil…
        => /nix/store/7jk6k46f56rszzc1bxi8mdrvcw53pym4-xz-5.2.5-bin
        ╚═══bin/lzmadec: …LIBC_2.4.GLIBC_2.3.4./nix/store/nq5q61hm0r9y5f215nkmm1gjkmha8jkq-xz-5.2.5/lib:/nix/store>
            => /nix/store/nq5q61hm0r9y5f215nkmm1gjkmha8jkq-xz-5.2.5
```
