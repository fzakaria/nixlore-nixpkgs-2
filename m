From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Binary of Haskell package Ormolu is not linked into Haskell environment
Date: Fri, 19 Feb 2021 13:41:57 +0000
Message-ID: <113684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113684
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using the following Haskell setup:
```
    with pkgs;
    let
      myGHCVersion = haskell.packages.ghc8104;
      myHaskellPackages = ps: with ps; [
        cabal-install
        graphmod
        haskell-language-server
        headroom
        hlint
        ormolu
        stack
        weeder
        xmobar
        yesod-bin
      ];
      myHaskellEnvironment = myGHCVersion.ghcWithPackages myHaskellPackages;
```
And I noticed, that the built Haskell environment misses the `ormolu` executable. All other executables are present:
```
 $ readlink -f $(which ghc)
/nix/store/8dypl8m7b9mm3bgd3zmy37al1lib6zs0-ghc-8.10.4-with-packages/bin/ghc
 $ cd /nix/store/8dypl8m7b9mm3bgd3zmy37al1lib6zs0-ghc-8.10.4-with-packages/bin/
14:39:03 dominik@schwarzbaer:/nix/store/8dypl8m7b9mm3bgd3zmy37al1lib6zs0-ghc-8.10.4-with-packages/bin
 $ ls -l
total 180
lrwxrwxrwx 1 root root  79 Jan  1  1970 aeson-pretty -> /nix/store/b0hc1lb586q92z5iyqq6ihnq8yzdq232-aeson-pretty-0.8.8/bin/aeson-pretty
lrwxrwxrwx 1 root root  74 Jan  1  1970 brittany -> /nix/store/fk4myp4q28zv9y7wxmf335gs1xx7q9k0-brittany-0.13.1.0/bin/brittany
lrwxrwxrwx 1 root root  79 Jan  1  1970 cabal -> /nix/store/3cfq1hrfbp9i67zmva2rm5nd9z4x9h2g-cabal-install-3.2.0.0-git/bin/cabal
lrwxrwxrwx 1 root root  68 Jan  1  1970 cpphs -> /nix/store/6z7p5pxhwpmqhl66ly41q2wsci5dl7v6-cpphs-1.20.9.1/bin/cpphs
lrwxrwxrwx 1 root root  67 Jan  1  1970 demo -> /nix/store/q4dpz3rc34nx27afr41vh48qrv3nl87z-retrie-0.1.1.1/bin/demo
lrwxrwxrwx 1 root root  66 Jan  1  1970 dhall -> /nix/store/5i2mqzrjnprkgrl1ik1nsgzksxlrs2ny-dhall-1.38.0/bin/dhall
lrwxrwxrwx 1 root root  76 Jan  1  1970 example -> /nix/store/9czla6x76h0j8hrmxdm1dz07a4asyg5q-open-browser-0.2.1.0/bin/example
lrwxrwxrwx 1 root root  72 Jan  1  1970 floskell -> /nix/store/53snn5669sy3x7nax56sfkl75fcb5r2n-floskell-0.10.5/bin/floskell
lrwxrwxrwx 1 root root  73 Jan  1  1970 fourmolu -> /nix/store/6h6q3hqy6xgq1nidwidblasvk7j2274v-fourmolu-0.3.0.0/bin/fourmolu
lrwxrwxrwx 1 root root  76 Jan  1  1970 gen-hie -> /nix/store/rp82c5djc0ky4khk9p01vdc44cb31nh0-implicit-hie-0.1.2.5/bin/gen-hie
-r-xr-xr-x 1 root root 583 Jan  1  1970 ghc
-r-xr-xr-x 1 root root 590 Jan  1  1970 ghc-8.10.4
-r-xr-xr-x 1 root root 584 Jan  1  1970 ghci
-r-xr-xr-x 1 root root 591 Jan  1  1970 ghci-8.10.4
lrwxrwxrwx 1 root root  69 Jan  1  1970 ghcide -> /nix/store/0978k5vb2jlmswir2dnxpp7c4kzq5lh6-ghcide-0.7.3.0/bin/ghcide
lrwxrwxrwx 1 root root  75 Jan  1  1970 ghcide-bench -> /nix/store/0978k5vb2jlmswir2dnxpp7c4kzq5lh6-ghcide-0.7.3.0/bin/ghcide-bench
lrwxrwxrwx 1 root root  87 Jan  1  1970 ghcide-test-preprocessor -> /nix/store/0978k5vb2jlmswir2dnxpp7c4kzq5lh6-ghcide-0.7.3.0/bin/ghcide-test-preprocessor
-r-xr-xr-x 1 root root 271 Jan  1  1970 ghc-pkg
-r-xr-xr-x 1 root root 278 Jan  1  1970 ghc-pkg-8.10.4
lrwxrwxrwx 1 root root  71 Jan  1  1970 graphmod -> /nix/store/z8rmwcjvcf6d46h0vl1aycc2kn4k9l5m-graphmod-1.4.4/bin/graphmod
-r-xr-xr-x 1 root root 280 Jan  1  1970 haddock
lrwxrwxrwx 1 root root  77 Jan  1  1970 haddock-ghc-8.10.4 -> /nix/store/r94nwc7p8ds0nsnhlnp4ac1c0ri6p7hf-ghc-8.10.4/bin/haddock-ghc-8.10.4
lrwxrwxrwx 1 root root 103 Jan  1  1970 haskell-language-server -> /nix/store/5np6b0symsk0pxk61if5ah00pwcj3mm8-haskell-language-server-0.9.0.0/bin/haskell-language-server
lrwxrwxrwx 1 root root  23 Jan  1  1970 haskell-language-server-8.10 -> haskell-language-server
lrwxrwxrwx 1 root root  23 Jan  1  1970 haskell-language-server-8.10.4 -> haskell-language-server
lrwxrwxrwx 1 root root 111 Jan  1  1970 haskell-language-server-wrapper -> /nix/store/5np6b0symsk0pxk61if5ah00pwcj3mm8-haskell-language-server-0.9.0.0/bin/haskell-language-server-wrapper
lrwxrwxrwx 1 root root  79 Jan  1  1970 haskell-mustache -> /nix/store/33i1scqxmchk25djf0bbspn86pzw4cav-mustache-2.3.1/bin/haskell-mustache
lrwxrwxrwx 1 root root  73 Jan  1  1970 headroom -> /nix/store/0hzwjskinhgvl438paf7lbix45r43sqw-headroom-0.3.2.0/bin/headroom
lrwxrwxrwx 1 root root  71 Jan  1  1970 hie-bios -> /nix/store/90y9yyidrzclac6faddj51bn9s9aw2zp-hie-bios-0.7.2/bin/hie-bios
lrwxrwxrwx 1 root root  65 Jan  1  1970 hlint -> /nix/store/rgnw1ar459dgjpc18b8vac7bjkjp0rmr-hlint-3.2.7/bin/hlint
lrwxrwxrwx 1 root root  64 Jan  1  1970 hp2ps -> /nix/store/r94nwc7p8ds0nsnhlnp4ac1c0ri6p7hf-ghc-8.10.4/bin/hp2ps
lrwxrwxrwx 1 root root  66 Jan  1  1970 hpack -> /nix/store/0ka9blimvwiyvdj2z2rkwhqv5yqlpcpy-hpack-0.34.4/bin/hpack
lrwxrwxrwx 1 root root  62 Jan  1  1970 hpc -> /nix/store/r94nwc7p8ds0nsnhlnp4ac1c0ri6p7hf-ghc-8.10.4/bin/hpc
lrwxrwxrwx 1 root root  65 Jan  1  1970 hsc2hs -> /nix/store/r94nwc7p8ds0nsnhlnp4ac1c0ri6p7hf-ghc-8.10.4/bin/hsc2hs
lrwxrwxrwx 1 root root  72 Jan  1  1970 HsColour -> /nix/store/4iy6bl4rpljw019s1sakbi2g1njvmqjh-hscolour-1.24.4/bin/HsColour
lrwxrwxrwx 1 root root  77 Jan  1  1970 refactor -> /nix/store/1gz8k4hj50qg90cx8vi1x7rqbr0499al-apply-refact-0.9.0.0/bin/refactor
lrwxrwxrwx 1 root root  69 Jan  1  1970 retrie -> /nix/store/q4dpz3rc34nx27afr41vh48qrv3nl87z-retrie-0.1.1.1/bin/retrie
-r-xr-xr-x 1 root root 646 Jan  1  1970 runghc
lrwxrwxrwx 1 root root  72 Jan  1  1970 runghc-8.10.4 -> /nix/store/r94nwc7p8ds0nsnhlnp4ac1c0ri6p7hf-ghc-8.10.4/bin/runghc-8.10.4
-r-xr-xr-x 1 root root 650 Jan  1  1970 runhaskell
lrwxrwxrwx 1 root root  66 Jan  1  1970 shake -> /nix/store/6bxfxhpvn7a0nvybkz37igpgy9307mhg-shake-0.19.4/bin/shake
lrwxrwxrwx 1 root root  67 Jan  1  1970 stack -> /nix/store/dfzlmwd3z12p5r3bdpdyfihjjfvyjjlr-stack-2.5.1.1/bin/stack
lrwxrwxrwx 1 root root  88 Jan  1  1970 stylish-haskell -> /nix/store/4c7hpw01qzazivnrbchpqzfxfhpk5l32-stylish-haskell-0.12.2.0/bin/stylish-haskell
lrwxrwxrwx 1 root root  83 Jan  1  1970 utf8-troubleshoot -> /nix/store/k6vyxwr0hav87iwm5wqjq2ni2qf877qw-with-utf8-1.0.2.1/bin/utf8-troubleshoot
lrwxrwxrwx 1 root root  67 Jan  1  1970 weeder -> /nix/store/3kzncipxnm2kfab0jq0szr2q35d1h2bw-weeder-2.1.3/bin/weeder
lrwxrwxrwx 1 root root  66 Jan  1  1970 xmobar -> /nix/store/rnjaq9hcsz7f2w70m2blw6sw9z2mlmhw-xmobar-0.37/bin/xmobar
lrwxrwxrwx 1 root root  71 Jan  1  1970 yesod -> /nix/store/i83jadjz819y2hl3kvxg8hjb7z3j9l3l-yesod-bin-1.6.0.6/bin/yesod
```
Everything there, even `fourmolu`, but not `ormolu`. I saw that there is a line in `configuration-nix.nix` in the `haskell-modules` folder
```
  ormolu = enableSeparateBinOutput super.ormolu;
```
Maybe that's why the binary is not linked?

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/113684
