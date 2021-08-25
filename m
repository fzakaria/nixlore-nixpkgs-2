From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.riscv*.buildPackages.clang_10+ will fail to build due to passing a Clang-specific option to gcc
Date: Wed, 25 Aug 2021 21:54:46 +0000
Message-ID: <135628.c905902584@nixpkgs.nixlore.dev>
In-Reply-To: <135628@nixpkgs.nixlore.dev>
References: <135628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135628#issuecomment-905902584
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you are right. It was something to do with the shell I was using to test the patch:
```
nix-shell -E 'with import /home/trepetti/workspace/nixpkgs/default.nix {}; runCommand "dummy" { buildInputs = [ pkgsCross.riscv32-embedded.buildPackages.clang_11 ]; } ""'
```
When I set up a proper shell, I got the correct setup. Sorry!

I will make a PR to fix `clang_11` with your patch. Thank you for your help! I will leave this open in case we or anyone else are able to make headway on fixing `clang_10` and `clang_12`.
