From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add bootstrap tools for aarch64-darwin and add to supportedSystems
Date: Tue, 18 May 2021 18:07:42 +0000
Message-ID: <123557.c843411435@nixpkgs.nixlore.dev>
In-Reply-To: <123557@nixpkgs.nixlore.dev>
References: <123557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123557#issuecomment-843411435
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[grahamc@hyperchicken:~]$ (for f in bootstrap-tools.cpio.bz2  bzip2  cpio  mkdir  sh; do url="https://tarballs.nixos.org/stdenv-darwin/aarch64/20acd4c4f14040485f40e55c0a76c186aa8ca4f3/$f"; nix-prefetch-url "$url"; done; )
path is '/nix/store/cn4c1gcqd84v5ybx07kkspprd8w5nshx-bootstrap-tools.cpio.bz2'
1v2332k33akm6mrm4bj749rxnnmc2pkbgcslmd0bbkf76bz2ildy
path is '/nix/store/9xi1jm60gbi5wb2n3bnbimrjh8nka763-bzip2'
1c7a2civpwviwr917xrn0dxgch59c7ajs5va2b3qfga0ll70zcca
path is '/nix/store/as2w0c2g5rn7d9rmnqb4vnlx9drhbz3q-cpio'
1pay9iaj6332nb5ikw36ch0ds2c94s2jxfgxg22aaaqld0yaajwv
path is '/nix/store/v8gi3b5960xz6wh1qfqn6j7rvahzc2qp-mkdir'
0n3644mwpnqmc90ds1x8q0rhkasp1zcdlk3bm84749p0smrd654k
path is '/nix/store/1bxpipz2w1qqa1w442fprcjs17prm0hj-sh'
132qg34xrl56isis2qx9q779znig16flg1yisfapqg6y4kc71fxl
```


```
[grahamc@hyperchicken:~]$ for f in bootstrap-tools.cpio.bz2  bzip2  cpio  mkdir  sh; do printf "%s: %s\n" "$f" "$(nix-hash --flat --base32 --type sha256 /nix/store/71mly5hl2qxmm1fmp1jwn2qwbdbwxpvs-stdenv-bootstrap-tools-aarch64-apple-darwin/on-server/$f)"; done
bootstrap-tools.cpio.bz2: 1v2332k33akm6mrm4bj749rxnnmc2pkbgcslmd0bbkf76bz2ildy
bzip2: 1c7a2civpwviwr917xrn0dxgch59c7ajs5va2b3qfga0ll70zcca
cpio: 1pay9iaj6332nb5ikw36ch0ds2c94s2jxfgxg22aaaqld0yaajwv
mkdir: 0n3644mwpnqmc90ds1x8q0rhkasp1zcdlk3bm84749p0smrd654k
sh: 132qg34xrl56isis2qx9q779znig16flg1yisfapqg6y4kc71fxl

[grahamc@hyperchicken:~]$ for f in bootstrap-tools.cpio.bz2  bzip2  cpio  mkdir  sh; do printf "%s: %s\n" "$f" "$(nix-hash --base32 --type sha256 /nix/store/71mly5hl2qxmm1fmp1jwn2qwbdbwxpvs-stdenv-bootstrap-tools-aarch64-apple-darwin/on-server/$f)"; done
bootstrap-tools.cpio.bz2: 1y2jkykx13r7f3a0w9kjnp62rp4yp3zddcq9c9xp86qz0lgn2qi7
bzip2: 1khs8s5klf76plhlvlc1ma838r8pc1qigk9f5bdycwgbn0nx240q
cpio: 17pxq61yjjvyd738fy9f392hc9cfzkl612sdr9rxr3v0dgvm8y09
mkdir: 1m9nk90paazl93v43myv2ay68c1arz39pqr7lk5ddbgb177hgg8a
sh: 17m3xrlbl99j3vm7rzz3ghb47094dyddrbvs2a6jalczvmx7spnj
```
