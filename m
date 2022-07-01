From: "Kirill A. Korinsky" <kirill@korins.ky>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] spidermonkey_*: remove useless dependency
Date: Fri, 01 Jul 2022 17:02:43 +0000
Message-ID: <179822.patch.b0a1e726e056@nixpkgs.nixlore.dev>
In-Reply-To: <179822@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822/commits/b0a1e726e0561d5c0c988a339319cc1514c7b5cd
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index 5854adf22dcb..be2f71eaf59f 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -14,7 +14,6 @@
 , pkg-config
 , python3
 , python39
-, rust-cbindgen
 , rustc
 , which
 , zip
@@ -48,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: rec {
     pkg-config
     # 78 requires python up to 3.9
     (if lib.versionOlder version "91" then python39 else python3)
-    rust-cbindgen
     rustc
     rustc.llvmPackages.llvm # for llvm-objdump
     which
