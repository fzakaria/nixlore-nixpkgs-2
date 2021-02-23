From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] Update pkgs/tools/security/grap/default.nix
Date: Tue, 23 Feb 2021 14:46:25 +0000
Message-ID: <114129.patch.21874d9707ee@nixpkgs.nixlore.dev>
In-Reply-To: <114129@nixpkgs.nixlore.dev>
References: <114129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114129/commits/21874d9707eed5ffe3dd46aedd9f111fb5b798fe
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions allowing cross-compilation

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/security/grap/default.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/security/grap/default.nix b/pkgs/tools/security/grap/default.nix
index 333e7a5f3aa7..4e8ac1179523 100644
--- a/pkgs/tools/security/grap/default.nix
+++ b/pkgs/tools/security/grap/default.nix
@@ -12,16 +12,19 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    bison
+    cmake
+    flex
+    python3
+  ];
+  
+  buildInputs = [
     boost.all
     libseccomp
-    flex
-    python3Packages.pefile
-    python3Packages.pyelftools
-    python3Packages.capstone
     swig4
-    bison
-    cmake
   ];
+  
+  strictDeps = true;
 
   cmakeFlags = [
     "-DPYTHON_SITE_DIR=$out/${python3.sitePackages}"
