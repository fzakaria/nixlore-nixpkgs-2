From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Thu, 04 Nov 2021 19:38:11 +0000
Message-ID: <142602.c961358229@nixpkgs.nixlore.dev>
In-Reply-To: <142602@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#issuecomment-961358229
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg-eval-lib-tests fails for some reason
```
FAIL: tests/du/basic
====================

--- exp 2021-11-04 18:31:28.992008206 +0000
+++ out 2021-11-04 18:31:28.953008138 +0000
@@ -1,7 +1,7 @@
 1      d/sub/2
 2      d/sub
-9      d/1
-12     d
+1      d/1
+4      d
 ===
 2      d/sub
-10     d
+2      d
FAIL tests/du/basic.sh (exit status: 1)
```
but `nix build ".#coreutils" --rebuild` completes locally
`nix build -f ./lib/tests/release.nix` too
