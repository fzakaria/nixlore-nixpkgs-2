From: "sandhose" <sandhose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (n)vim plugins building does not work on unstable
Date: Mon, 15 Nov 2021 08:13:03 +0000
Message-ID: <145980.c968634995@nixpkgs.nixlore.dev>
In-Reply-To: <145980@nixpkgs.nixlore.dev>
References: <145980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145980#issuecomment-968634995
X-GitHub-Login: sandhose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also got hit by this problem. This seems caused by this PR: https://github.com/NixOS/nixpkgs/pull/145105
My system builds fine with the commit just before that (https://github.com/NixOS/nixpkgs/commit/d083ae6247661365d77c1e8b4633b02662ec7b14), but not after (https://github.com/NixOS/nixpkgs/commit/8605fbd737e526c40ff8f01219db42b5d0076e23)

Build logs
```
error: builder for '/nix/store/dy8x458qa7c8fjf5fkz9rmd6lw87bjj7-vim-pack-dir.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/cn1rkqyjyikmksld9hgb3k8i140s8p11-vim-plugins
       > source root is vim-plugins
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > no Makefile, doing nothing
       > installing
       > ln: /nix/store/jsh5zza25zc7y5c0k7wyalbg5nnqmwy2-vim-pack-dir/pack/home-manager/start/rust-tools.nvim/.: cannot overwrite directory
       For full logs, run 'nix log /nix/store/dy8x458qa7c8fjf5fkz9rmd6lw87bjj7-vim-pack-dir.drv'.
error: 1 dependencies of derivation '/nix/store/ah8521zh2q7gvy531vfb8r3kggrky7r5-hm_nviminit.vim.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vnadsdh08h7hvv7af319a2bjxfa8f2bm-hm_nviminit.vim.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aaq5v9xl7sl1qjxssk1l5pp3ikn4jhlp-manifest.vim.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4ag0gmjpxw2bz31hy3vfdyxkyn9d4zbk-home-manager-files.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h6pwxbmwas93c804qhlzj30bmlc3n0sz-home-manager-files.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vf2h7y1p9rlnxpwc4ga545xhlqkk7xz8-neovim-master.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i2vkbzz1drcww9wv910q7qqwdipshbin-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x4c441lhmnyqkg0n2mpfcfj2pdk3rb9r-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/847yhriar78zfnlbb88d9rh10x045ps0-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fr4yfa5a79pvpp095m3gv4zah1fs9czv-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3jgcywkvl97bmp3qnll687cpib6ka9r6-unit-home-manager-root.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/859piibkh239phbx0x8minah7sh1gk2d-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w4ihyy1dny3fxqq8j9virmlz7vllg67i-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hkacykh2ch7f8r43rw60bnxn581ki0hi-nixos-system-sandhose-desktop-21.11.20211108.8605fbd.drv' failed to build
```
