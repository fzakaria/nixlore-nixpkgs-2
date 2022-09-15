From: "Bryan Tan" <bryantan@technius.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] antlr4_10: init
Date: Thu, 15 Sep 2022 08:57:14 +0000
Message-ID: <191299.patch.a195a65efe8f@nixpkgs.nixlore.dev>
In-Reply-To: <191299@nixpkgs.nixlore.dev>
References: <191299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191299/commits/a195a65efe8fd561c256eaea2c9c2076f8ce4220
X-GitHub-Login: Technius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/antlr/4.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/tools/parsing/antlr/4.nix b/pkgs/development/tools/parsing/antlr/4.nix
index 3ddab6a9b17b..cae89e63c3b0 100644
--- a/pkgs/development/tools/parsing/antlr/4.nix
+++ b/pkgs/development/tools/parsing/antlr/4.nix
@@ -111,6 +111,22 @@ in {
     })
   ).antlr;
 
+  antlr4_10 = (
+    (mkAntlr {
+      version = "4.10.1";
+      sourceSha256 = "sha256-Z1P81L0aPbimitzrHH/9rxsMCA6Qn3i42jFbUmVqu1E=";
+      jarSha256 = "sha256-QZSdQfINMdW4J3GHc13XVRCN9Ss422yGUQjTOCBA+Rg=";
+    }).extend (self: super: {
+      runtime.cpp = super.runtime.cpp.overrideAttrs (attrs: {
+        buildInputs = lib.optional stdenv.isLinux libuuid ++ attrs.buildInputs;
+        cmakeFlags = [
+          "-DANTLR4_INSTALL=ON"
+          "-DANTLR_BUILD_CPP_TESTS=OFF"
+        ];
+      });
+    })
+  ).antlr;
+
   antlr4_9 = (
     (mkAntlr {
       version = "4.9.3";
