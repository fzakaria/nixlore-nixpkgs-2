From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap Reform and aarch64-linux's GCC Upgrade
Date: Sat, 07 Jan 2023 21:27:08 +0000
Message-ID: <208412.c1374618247@nixpkgs.nixlore.dev>
In-Reply-To: <208412@nixpkgs.nixlore.dev>
References: <208412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208412#issuecomment-1374618247
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possible Solutions

5. [Enable `rebootstrap`](https://github.com/NixOS/nixpkgs/pull/209462) on troublesome platforms
   - Cons:
     - it's a temporary band-aid like 1-4 are
     - extra builds of a bunch of packages on aarch64, but [mostly small/fast ones](https://github.com/NixOS/nixpkgs/pull/209462#issuecomment-1374609543)
   - Pros:
     - don't need to upload new bootstrap-files to `tarballs.nixos.org` (cumbersome process, imposes a hosting burden for the rest of eternity)
     - zero added rebuilds on non-aarch64 platforms
     - a one-liner, easy to revert later when we fix things the right way

6. Make `gcc`'s `stage1` a separate derivation and configure `stage2` with `--disable-bootstrap`.
   - Pros:
     - zero additional rebuilds compared to the current approach
     - avoids the static-`lib{mpfr,mpc,gmp,isl}.a` hack in stage3 (stdenv `stages.nix` will automatically use `gcc.stage1` to build them).
     - no more "frankenstein gcc" which is partly compiled by itself and partly compiled by the bootstrapFiles gcc.
     - allows the "rumored to be a combined mode that can build GCC and glibc together" that @tpwrules mentioned
   - Cons:
     - nobody has implemented this yet 

IMHO 6 is the long-term solution.
