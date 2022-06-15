From: "Marco A L Barbosa" <malbarbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] mozart2: fix build.
Date: Wed, 15 Jun 2022 14:19:39 +0000
Message-ID: <177765.patch.14dd8631b52c@nixpkgs.nixlore.dev>
In-Reply-To: <177765@nixpkgs.nixlore.dev>
References: <177765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177765/commits/14dd8631b52c35e55d15a84c69c34bf82822b263
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mozart/default.nix       |  2 ++
 pkgs/development/compilers/mozart/patch-limits.diff | 10 ++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/compilers/mozart/patch-limits.diff

diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
index 4c066de860a5..2ac3a1ea22d7 100644
--- a/pkgs/development/compilers/mozart/default.nix
+++ b/pkgs/development/compilers/mozart/default.nix
@@ -34,6 +34,8 @@ in stdenv.mkDerivation rec {
     sha256 = "1hgh1a8hgzgr6781as4c4rc52m2wbazdlw3646s57c719g5xphjz";
   };
 
+  patches = [ ./patch-limits.diff ];
+
   postConfigure = ''
     cp ${bootcompiler} bootcompiler/bootcompiler.jar
   '';
diff --git a/pkgs/development/compilers/mozart/patch-limits.diff b/pkgs/development/compilers/mozart/patch-limits.diff
new file mode 100644
index 000000000000..336f5b3dbbdd
--- /dev/null
+++ b/pkgs/development/compilers/mozart/patch-limits.diff
@@ -0,0 +1,10 @@
+--- mozart2-2.0.1.orig/vm/vm/main/core-forward-decl.hh	2018-09-05 03:16:51.000000000 +0200
++++ mozart2-2.0.1/vm/vm/main/core-forward-decl.hh	2021-08-03 10:31:50.281476430 +0200
+@@ -36,6 +36,7 @@
+ #include <cstdint>
+ #include <ostream>
+ #include <functional>
++#include <limits>
+ #include <memory>
+ #include <cassert>
+ 
