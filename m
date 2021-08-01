From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New GCC packaging -- separating compilers from runtime libraries
Date: Sun, 01 Aug 2021 17:24:51 +0000
Message-ID: <132340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132340
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've split up the LLVM toolchain in this manner, which has been great for build times and managing complexity. GCC, however, needs the same treatment, however. We should do this for GCC's own sake, and also because not until both toolchains are so cleaned up can we make *vast* simplifications to cc-wrapper, etc.

The best precedent for how to do this is the Exherbo distro's packaging of GCC:

- compiler: ~~https://git.exherbo.org/arbor.git/tree/packages/sys-devel/gcc~~ https://gitlab.exherbo.org/exherbo/arbor/-/tree/master/packages/sys-devel/gcc
- libraries: ~~https://git.exherbo.org/arbor.git/tree/packages/sys-libs~~ https://gitlab.exherbo.org/exherbo/arbor/-/tree/master/packages/sys-libs

There is also https://github.com/richfelker/musl-cross-make, which is doing what we want to do, but in a more BSD-style, one-big-make-invocation manner.

Lastly, there have also been a few attempts in this direction before on the Nixpkgs side:

 - libgcc: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gcc/libgcc/default.nix
 - libstdc++: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/{libraries/gcc/libstdc++/5.nix
 - https://github.com/NixOS/nixpkgs/pull/40637 which does something somewhat like what this issue proposes.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132340
