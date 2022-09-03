From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install can't link pandoc-types
Date: Sat, 03 Sep 2022 19:19:18 +0000
Message-ID: <189336.c1236185103@nixpkgs.nixlore.dev>
In-Reply-To: <189336@nixpkgs.nixlore.dev>
References: <189336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189336#issuecomment-1236185103
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for trying. I'll experiment a bit and see if I can narrow down the problem any further.

In the meantime, just to check my own sanity, here's a test i did just now. As you can see, I removed `~/.cabal` and there's no `./dist-newstyle` or other build artifacts in the directory.

```
❯ rm -rf ~/.cabal

~/cabal-pandoc-issue via λ 9.0.2 
❯ ls -a
.  ..  cabal-pandoc-issue.cabal  Main.hs

~/cabal-pandoc-issue via λ 9.0.2 
❯ nix-shell -p "haskellPackages.ghcWithPackages (p: [p.pandoc p.pandoc-types])" -p cabal-install -I nixpkgs=channel:nixos-unstable

~/cabal-pandoc-issue via λ 9.0.2 via ❄️  impure (shell) 
❯ cabal update
Config file path source is default config file.
Config file not found: /home/amy/.cabal/config
Writing default configuration to /home/amy/.cabal/config
Downloading the latest package list from hackage.haskell.org
Package list of hackage.haskell.org has been updated.
The index-state is set to 2022-09-03T19:04:13Z.

~/cabal-pandoc-issue via λ 9.0.2 via ❄️  impure (shell) took 20s 
❯ cabal build
Resolving dependencies...
Build profile: -w ghc-9.0.2 -O1
In order, the following will be built (use -v for more details):
 - cabal-pandoc-issue-0.1.0.0 (exe:cabal-pandoc-issue) (first run)
Configuring executable 'cabal-pandoc-issue' for cabal-pandoc-issue-0.1.0.0..
Preprocessing executable 'cabal-pandoc-issue' for cabal-pandoc-issue-0.1.0.0..
Building executable 'cabal-pandoc-issue' for cabal-pandoc-issue-0.1.0.0..
[1 of 1] Compiling Main             ( Main.hs, /home/amy/cabal-pandoc-issue/dist-newstyle/build/x86_64-linux/ghc-9.0.2/cabal-pandoc-issue-0.1.0.0/x/cabal-pandoc-issue/build/cabal-pandoc-issue/cabal-pandoc-issue-tmp/Main.o )
Linking /home/amy/cabal-pandoc-issue/dist-newstyle/build/x86_64-linux/ghc-9.0.2/cabal-pandoc-issue-0.1.0.0/x/cabal-pandoc-issue/build/cabal-pandoc-issue/cabal-pandoc-issue ...
/nix/store/bbgmrb37psjkkpxly60zg9w56sfyszrq-pandoc-types-1.22.2.1/lib/ghc-9.0.2/x86_64-linux-ghc-9.0.2/pandoc-types-1.22.2.1-DMBE1SgShBR4Tq1LFTfSNs/libHSpandoc-types-1.22.2.1-DMBE1SgShBR4Tq1LFTfSNs.a(Definition.o)(.text..Lr1pVA_info+0x22): error: relocation overflow: reference to local symbol 833 in /nix/store/bbgmrb37psjkkpxly60zg9w56sfyszrq-pandoc-types-1.22.2.1/lib/ghc-9.0.2/x86_64-linux-ghc-9.0.2/pandoc-types-1.22.2.1-DMBE1SgShBR4Tq1LFTfSNs/libHSpandoc-types-1.22.2.1-DMBE1SgShBR4Tq1LFTfSNs.a(Definition.o)
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
```
