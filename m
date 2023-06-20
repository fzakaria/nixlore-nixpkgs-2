From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mavenfod: make mvnHash empty by default
Date: Tue, 20 Jun 2023 06:18:44 +0000
Message-ID: <238701.patch.b704c4f97b67@nixpkgs.nixlore.dev>
In-Reply-To: <238701@nixpkgs.nixlore.dev>
References: <238701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238701/commits/b704c4f97b6710634df58ed432b2bc7dc2bf8455
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/java-modules/maven-fod.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/java-modules/maven-fod.nix b/pkgs/development/java-modules/maven-fod.nix
index 8f56c4aa9b32..5b2dabcd87fc 100644
--- a/pkgs/development/java-modules/maven-fod.nix
+++ b/pkgs/development/java-modules/maven-fod.nix
@@ -7,8 +7,7 @@
 , patches ? [ ]
 , pname
 , version
-, mvnSha256 ? "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
-, mvnHash ? "sha256-${mvnSha256}"
+, mvnHash ? ""
 , mvnFetchExtraArgs ? { }
 , mvnParameters ? ""
 , ...
@@ -41,6 +40,7 @@ stdenv.mkDerivation (rec {
 
     # don't do any fixup
     dontFixup = true;
+    outputHashAlgo = if mvnHash != "" then null else "sha256";
     outputHashMode = "recursive";
     outputHash = mvnHash;
   } // mvnFetchExtraArgs);
