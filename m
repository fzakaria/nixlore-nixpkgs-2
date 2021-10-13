From: "Piper McCorkle" <contact@piperswe.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] lib: clean up sparc64
Date: Wed, 13 Oct 2021 03:38:47 +0000
Message-ID: <141448.patch.b03258040adf@nixpkgs.nixlore.dev>
In-Reply-To: <141448@nixpkgs.nixlore.dev>
References: <141448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141448/commits/b03258040adf10141809d5dbb80e526a5276be69
X-GitHub-Login: piperswe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/doubles.nix  | 2 ++
 lib/systems/examples.nix | 2 +-
 lib/systems/inspect.nix  | 1 +
 3 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index e443fd21edb4..debfbad7dde6 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -83,6 +83,8 @@ in {
   or1k          = filterDoubles predicates.isOr1k;
   m68k          = filterDoubles predicates.isM68k;
   s390          = filterDoubles predicates.isS390;
+  sparc         = filterDoubles predicates.isSparc;
+  sparc64       = filterDoubles predicates.isSparc64;
   js            = filterDoubles predicates.isJavaScript;
 
   bigEndian     = filterDoubles predicates.isBigEndian;
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 01e2a8efc418..fea4f36204f9 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -156,7 +156,7 @@ rec {
     config = "s390x-unknown-linux-gnu";
   };
 
-  sparc64 = {
+  sparc64-linux = {
     config = "sparc64-unknown-linux-gnu";
   };
 
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index 718954e0839a..0bc914d8731e 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -20,6 +20,7 @@ rec {
     isMmix         = { cpu = { family = "mmix"; }; };
     isRiscV        = { cpu = { family = "riscv"; }; };
     isSparc        = { cpu = { family = "sparc"; }; };
+    isSparc64      = { cpu = { family = "sparc"; bits = 64; }; };
     isWasm         = { cpu = { family = "wasm"; }; };
     isMsp430       = { cpu = { family = "msp430"; }; };
     isVc4          = { cpu = { family = "vc4"; }; };
