From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: patches: reorganize and simplify
Date: Sat, 02 Sep 2023 23:50:43 +0000
Message-ID: <250496.c1703966131@nixpkgs.nixlore.dev>
In-Reply-To: <250496@nixpkgs.nixlore.dev>
References: <250496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250496#issuecomment-1703966131
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ export ATTR="legacyPackages.x86_64-darwin.gcc11" && nix-diff $(nix eval --raw ".?rev=$(git merge-base master HEAD)#${ATTR}.drvPath") $(nix eval --raw ".#${ATTR}.drvPath")                                                    - /nix/store/l9iandxk0hr73jgn6bzg0xd59kryiryn-gcc-wrapper-11.4.0.drv:{out}
+ /nix/store/802gh7hc6ppny98pf2rxd98fb5kcvgr0-gcc-wrapper-11.4.0.drv:{out}
• The input derivation named `gcc-11.4.0` differs
  - /nix/store/lk2a3giq4jgf5rkbyhscpi6vy1ydmgbm-gcc-11.4.0.drv:{info,lib,man,out}
  + /nix/store/gdqq0iymr5cmpqykm3iamjs280zir581-gcc-11.4.0.drv:{info,lib,man,out}
  • The set of input source names do not match:
      + no-sys-dirs-riscv.patch
      + ppc-musl.patch
  • The set of input derivation names do not match:
      - ff4bf326d03e750a8d4905ea49425fe7d15a04b8..gcc-11.4-darwin-r0.diff
  • The environments do not match:
      patches=''
      /nix/store/8bl27bnyrs5s6hw33xvbh5msxh5zsqjy-fix-bug-80431.patch /nix/store/pz03lhak99nzyyni72m14zsjzfjvqvr8-no-sys-dirs.patch /nix/store/m4q8mcyx12nr1dabsk2z88g8nnqg5j51-ff4bf326d03e750a8d4905ea49425fe7d15a04b8..gcc-11.4-darwin-r0.diff/nix/store/k346ih554hrnzq136jps90xq7v11z3vc-no-sys-dirs-riscv.patch /nix/store/632b0y5mkcdwbsw2g3xh5qznw2vv5axr-ppc-musl.patch /nix/store/fcs94pxlllbjfb3d2p4sf2rxpiyv1is7-gcc-issue-103910.patch
  ''
```

the removal of darwin-r0.diff patch from gcc11 maybe was intentional.

Can't test darwin builds because the community builder says "error: writing to file: No space left on device"

Can someone with darwin run
`nix build ".#gcc11" --system x86_64-darwin`
