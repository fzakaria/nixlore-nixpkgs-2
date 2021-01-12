From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openjpeg: use stable patch URLs
Date: Tue, 12 Jan 2021 05:59:07 +0000
Message-ID: <109085.patch.2ae40dd9e8c8@nixpkgs.nixlore.dev>
In-Reply-To: <109085@nixpkgs.nixlore.dev>
References: <109085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109085/commits/2ae40dd9e8c87c9aee970e1dda0d8fb52b351fad
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openjpeg/2.x.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openjpeg/2.x.nix b/pkgs/development/libraries/openjpeg/2.x.nix
index edb9c9bf8c90..cde38390bf98 100644
--- a/pkgs/development/libraries/openjpeg/2.x.nix
+++ b/pkgs/development/libraries/openjpeg/2.x.nix
@@ -13,9 +13,16 @@ callPackage ./generic.nix (args // rec {
 
   patches = [
     ./fix-cmake-config-includedir.patch
+
+    # Fix finding openjpeg.h: https://github.com/uclouvain/openjpeg/pull/1321
+    (fetchpatch {
+      url = "https://github.com/uclouvain/openjpeg/pull/1321/commits/14f4c27e7c91f745a1dda9991b5deea3cbef2072.patch";
+      sha256 = "sha256-lVnzMAy6pSKFnz9eEneDld6zpzfsAmGurPOjTU5Nqnw=";
+    })
     (fetchpatch {
-      url = "https://patch-diff.githubusercontent.com/raw/uclouvain/openjpeg/pull/1321.patch";
-      sha256 = "1cjpr76nf9g65nqkfnxnjzi3bv7ifbxpc74kxxibh58pzjlp6al8";
+      url = "https://github.com/uclouvain/openjpeg/pull/1321/commits/4d0b49edad7fb31ebbf03c60a45b72aaa7b7412b.patch";
+      sha256 = "sha256-zU7t6SjmGjt35w875GSQnoTDl8V8yzG1LK2QY0jEnZM=";
     })
+
   ];
 })
