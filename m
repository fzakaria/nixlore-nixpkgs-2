From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boehmgc: refine test-disablement
Date: Mon, 07 Nov 2022 06:28:45 +0000
Message-ID: <199980.patch.c92a5e6a316b@nixpkgs.nixlore.dev>
In-Reply-To: <199980@nixpkgs.nixlore.dev>
References: <199980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199980/commits/c92a5e6a316bcf4bccdb7d69ffa4783fc15c2c71
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 172f9cf80723482ab506365902a21025963bf4da disabled the checks
for boehmgc on darwin-x86_64 with the comment "`gctest` fails under
emulation on aarch64-darwin".

Presumably this is because the test does not work under Apple's
Rosetta binary translator, which is used to execute x86_64 binaries
on aarch64 hosts.  The `check` phase would only use this translator
if a narrower condition is met:

```
stdenv.isDarwin && stdenv.buildPlatform.isAarch64 && stdenv.hostPlatform.isx86_64
```

Let's use that condition instead, mainly as documentation so people
don't think that the boehm-gc test suite is unreliable (this
happened already in https://github.com/NixOS/nixpkgs/pull/198591).
The boehm-gc test suite is actually quite good, and it is extremely
important to run the tests for this particular package because of
the number of advanced conservative-collector techniques it uses.
Malfunctions here can cause use-after-`free()` bugs that don't
correspond to any particular invocation of `free()` the way they
would in a C/C++ program.  They are incredibly difficult to track
down.
---
 pkgs/development/libraries/boehm-gc/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
index 513ae50298e2..182b36c5788a 100644
--- a/pkgs/development/libraries/boehm-gc/default.nix
+++ b/pkgs/development/libraries/boehm-gc/default.nix
@@ -31,7 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional enableLargeConfig "--enable-large-config";
 
   # `gctest` fails under emulation on aarch64-darwin
-  doCheck = !(stdenv.isDarwin && stdenv.isx86_64);
+  # https://github.com/NixOS/nixpkgs/pull/191339#issuecomment-1250205225
+  doCheck = !(stdenv.isDarwin && stdenv.buildPlatform.isAarch64 && stdenv.hostPlatform.isx86_64);
 
   enableParallelBuilding = true;
 
