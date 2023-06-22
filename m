From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djgpp: move makeWrapper to nativeBuildInputs
Date: Thu, 22 Jun 2023 23:34:25 +0000
Message-ID: <239264.patch.035bbb7f96e0@nixpkgs.nixlore.dev>
In-Reply-To: <239264@nixpkgs.nixlore.dev>
References: <239264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239264/commits/035bbb7f96e03f9abe4d8b36b8600d41204fc6f1
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/djgpp/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
index 51b3eb8964e5..25d1e0773cc0 100644
--- a/pkgs/development/compilers/djgpp/default.nix
+++ b/pkgs/development/compilers/djgpp/default.nix
@@ -41,12 +41,15 @@ stdenv.mkDerivation rec {
     runHook postPatch
   '';
 
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
   buildInputs = [
     bison
     curl
     file
     flex
-    makeWrapper
     perl
     texinfo
     unzip
