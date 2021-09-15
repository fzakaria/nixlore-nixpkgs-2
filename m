From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clangStdenv does not strip on Linux
Date: Wed, 15 Sep 2021 14:36:50 +0000
Message-ID: <138013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138013
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux stdenv sets

https://github.com/NixOS/nixpkgs/blob/722c8c9529baadd73fb0e5cf1ec896ca2a90b8f3/pkgs/stdenv/linux/default.nix#L379-L381

But that flag is specific to GNU strip, and LLVM's strip will fail if passed it.  Conveniently, we silence all errors from stripping, so this has gone unnoticed until now:

https://github.com/NixOS/nixpkgs/blob/722c8c9529baadd73fb0e5cf1ec896ca2a90b8f3/pkgs/build-support/setup-hooks/strip.sh#L54

I noticed this while trying to fix `pkgsLLVM.python3`.  One of the reasons it doesn't work is that it has `openssl.dev` in `disallowedRequisites`, and strip should be removing that reference but isn't. 

What I'm not sure about here is the best way to fix this.  There's nothing platform-specific about this option, so it shouldn't live in the Linux stdenv.  (Other platforms like NetBSD use GNU binutils by default.)  Ideally it would be a conditional in the strip setup hook, but we don't really have a bash equivalent to `stdenv.cc.isGNU`.  So where (in Nix) should we check this and set the variable?

cc @sternenseemann

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138013
