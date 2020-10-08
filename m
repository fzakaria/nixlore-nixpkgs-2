From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Thu, 08 Oct 2020 19:04:42 +0000
Message-ID: <97407.c705764391@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-705764391
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My attempt:
<pre>
HEAD is now at ab87e397603 ghc865-binary: reduce rpath size on aarch64 (prevent SEGV #97407)
$ xargs env NIX_REMOTE='ssh-ng://vcunat@aarch64.nixos.community?compress=true' nix build --argstr system aarch64-linux -f .
ghc

error: --- Error --- nix-daemon
builder for '/nix/store/af7an5c65km09ssrk9axhdg6mmrag1rk-hscolour-1.24.4.drv' failed with exit code 139; last 10 log lines:
  building
  /nix/store/ky2gp7mg828vcygi9d82q2prqcxql1pw-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc-pkg: /nix/store/mbd1w6i6b98wbh5pf0ikghs1fz5p24j7-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/ky2gp7mg828vcygi9d82q2prqcxql1pw-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc-pkg)
  /nix/store/ky2gp7mg828vcygi9d82q2prqcxql1pw-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc-pkg: /nix/store/mbd1w6i6b98wbh5pf0ikghs1fz5p24j7-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/ky2gp7mg828vcygi9d82q2prqcxql1pw-ghc-8.6.5-binary/libHSterminfo-0.4.1.2-ghc8.6.5.so)
  Preprocessing library for hscolour-1.24.4..
  Building library for hscolour-1.24.4..
  /nix/store/ky2gp7mg828vcygi9d82q2prqcxql1pw-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc: /nix/store/mbd1w6i6b98wbh5pf0ikghs1fz5p24j7-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/ky2gp7mg828vcygi9d82q2prqcxql1pw-ghc-8.6.5-binary/libHShaskeline-0.7.4.3-ghc8.6.5.so)
  /nix/store/ky2gp7mg828vcygi9d82q2prqcxql1pw-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc: /nix/store/mbd1w6i6b98wbh5pf0ikghs1fz5p24j7-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/ky2gp7mg828vcygi9d82q2prqcxql1pw-ghc-8.6.5-binary/libHSghc-8.6.5-ghc8.6.5.so)
  /nix/store/ky2gp7mg828vcygi9d82q2prqcxql1pw-ghc-8.6.5-binary/lib/ghc-8.6.5/bin/ghc: /nix/store/mbd1w6i6b98wbh5pf0ikghs1fz5p24j7-ncurses-6.2-abi5-compat/lib/libtinfo.so.5: no version information available (required by /nix/store/ky2gp7mg828vcygi9d82q2prqcxql1pw-ghc-8.6.5-binary/libHSterminfo-0.4.1.2-ghc8.6.5.so)
  [ 1 of 16] Compiling Language.Haskell.HsColour.Classify ( Language/Haskell/HsColour/Classify.hs, dist/build/Language/Haskell/HsColour/Classify.o )
  /nix/store/k832pghqg9z887j8py47ddhwzrn4yj1f-stdenv-linux/setup: line 1302:   249 Segmentation fault      (core dumped) ./Setup build
error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/3wqqb3qmb6cjb0ngqypc45pgmfr3yqzj-hscolour-1.24.4.drv' failed to build
[1 built (1 failed), 0.0 MiB DL]
error: error: --- Error --- nix-daemon
1 dependencies of derivation '/nix/store/v6zzafbdnpr2h45ydw80rin3agpwr1jz-ghc-8.8.4.drv' failed to build
</pre>
