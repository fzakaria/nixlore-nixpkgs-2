From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueprint-compiler: add darwin support
Date: Fri, 08 Sep 2023 15:25:39 +0000
Message-ID: <254059.patch.a6a01252d5f7@nixpkgs.nixlore.dev>
In-Reply-To: <254059@nixpkgs.nixlore.dev>
References: <254059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254059/commits/a6a01252d5f73ad2c3e6e32aaabfff0bd2a41ef0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/blueprint/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
index 1e5dea00f4c4..99b275db2aa6 100644
--- a/pkgs/development/compilers/blueprint/default.nix
+++ b/pkgs/development/compilers/blueprint/default.nix
@@ -44,7 +44,8 @@ stdenv.mkDerivation (finalAttrs: {
     xvfb-run
   ];
 
-  doCheck = true;
+  # requires xvfb-run
+  doCheck = !stdenv.isDarwin;
 
   checkPhase = ''
     runHook preCheck
@@ -65,6 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.gnome.org/jwestman/blueprint-compiler";
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ benediktbroich paveloom ranfdev ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 })
