From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Sat, 26 Feb 2022 09:57:58 +0000
Message-ID: <161158.c1051934893@nixpkgs.nixlore.dev>
In-Reply-To: <161158@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#issuecomment-1051934893
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging this PR is enough in order for Hydra to cross-build a usable bootstrap-files.tar.xz.  Once that happens I will submit another commit with `pkgs/stdenv/linux/bootstrap-files/mips64el.nix` pointing at those outputs and their hashes.

Here is the command that I used to build the bootstrap-files.tar.xz I used for testing:

```
nix-build  -E '(import /nix/git/bootstrap/pkgs/stdenv/linux/make-bootstrap-tools-cross.nix { }).mips64el-linux-gnuabi64.build'
```

Is there something else that needs to be done in order to tell Hydra that it should evaluate the expression above and build the derivation?  I'm following the example of a5851f18c5c87348d86b36741290201eb43258ac where https://hydra.nixos.org/build/159891432 was used to produce the trustable values for `pkgs/stdenv/linux/bootstrap-files/riscv64.nix`.

Merging the other mips64-related PRs is not needed for the bootstrap-files; the other PRs affect the build of the bootstrap `nix` binary (which isn't in the bootstrap tarball) and the copy of nixpkgs used on the bootstrap host.
