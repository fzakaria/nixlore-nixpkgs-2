From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: enable strictDeps in bootstrap packages
Date: Sun, 22 May 2022 12:10:15 +0000
Message-ID: <173909.c1133882181@nixpkgs.nixlore.dev>
In-Reply-To: <173909@nixpkgs.nixlore.dev>
References: <173909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173909#issuecomment-1133882181
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright, only one more
```
$ nix-diff $(nix eval --raw ".#bash.drvPath") $(nix eval --raw --expr 'with import ./. { config = { strictDepsByDefault = true; }; }; bash.drvPath' --impure)
- /nix/store/1s8vhyfq82127wrkrzqnl4jrn68kc74a-bash-5.1-p16.drv:{out}
+ /nix/store/mla63jkfy61507fvbxa2x92zskxrkpsn-bash-5.1-p16.drv:{out}
• The input derivation named `bootstrap-stage4-gcc-wrapper-11.3.0` differs
  - /nix/store/npj5218170k7nqr744ji146r71cnfhnc-bootstrap-stage4-gcc-wrapper-11.3.0.drv:{out}
  + /nix/store/19l65594r0r68dyyaikpr2ckbxgw4ck9-bootstrap-stage4-gcc-wrapper-11.3.0.drv:{out}
  • The input derivation named `gcc-11.3.0` differs
    - /nix/store/6hl94g48qsxbv2w0h4v6gdxn1g1s9hsi-gcc-11.3.0.drv:{info,lib,man,out}
    + /nix/store/6j2fmb1cj46bnivyskd64dlf2xbgz8fm-gcc-11.3.0.drv:{info,lib,man,out}
    • The environments do not match:
        strictDeps=1
  • Skipping environment comparison
• The input derivation named `bootstrap-stage4-stdenv-linux` differs
  - /nix/store/2rsa0xsw9k127hq276sqy74gzpc0wcbw-bootstrap-stage4-stdenv-linux.drv:{out}
  + /nix/store/y5bcnivsn21qxi8hp9rh0r7mzzr5dgp4-bootstrap-stage4-stdenv-linux.drv:{out}
  • The input derivation named `bootstrap-stage4-gcc-wrapper-11.3.0` differs
    • These two derivations have already been compared
  • Skipping environment comparison
• Skipping environment comparison
```

i'll probably do gcc in a separate PR
