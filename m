From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.*.terminfo may use a different version in the cross compared to the native case
Date: Thu, 02 Mar 2023 12:31:38 +0000
Message-ID: <219161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219161
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

terminfo is a core package and thus bundled with GHC – 8.8.4 ships terminfo-0.4.1.4, 9.2.6 terminfo-0.4.1.5. Due to GHC's build system, terminfo is not built when we are building a cross-compiler. For this reason we have the following kind of override in the package set configurations:

https://github.com/NixOS/nixpkgs/blob/09b11341b9c1e0ac8368e58917048c9c549c3c87/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix#L43

Since we only have a single version of terminfo in the package set at the moment (the latest one), this means that for e.g. the GHC 8.8.4 package set the version of terminfo changes when we are cross compiling.

The question is: Is the impact of this bad enough that we should care to fix it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219161
