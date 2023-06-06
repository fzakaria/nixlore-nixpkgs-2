From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnugrep: enable parallel build and tests
Date: Tue, 06 Jun 2023 19:13:57 +0000
Message-ID: <236229.c1579313592@nixpkgs.nixlore.dev>
In-Reply-To: <236229@nixpkgs.nixlore.dev>
References: <236229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236229#issuecomment-1579313592
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added ` gnugrep: disable gnulib tests on x86_64-darwin as well`. It's a slightly different but equivalent patch that uses equivalent helpers:

```diff
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -19,2 +19,4 @@ stdenv.mkDerivation {
-  # Some gnulib tests fail on Musl: https://github.com/NixOS/nixpkgs/pull/228714
-  postPatch = if stdenv.hostPlatform.isMusl then ''
+  # Some gnulib tests fail
+  # - on Musl: https://github.com/NixOS/nixpkgs/pull/228714
+  # - on x86_64-darwin: https://github.com/NixOS/nixpkgs/pull/228714#issuecomment-1576826330
+  postPatch = if stdenv.hostPlatform.isMusl || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) then ''
```

Tested eval as:

```
$ nix repl . --argstr system x86_64-darwin
nix-repl> gnugrep.postPatch
"sed -i 's:gnulib-tests::g' Makefile.in\n"
```

Looks expected.
