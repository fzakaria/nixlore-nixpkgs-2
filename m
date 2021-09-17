From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squeekboard: fix build with rust 1.54
Date: Fri, 17 Sep 2021 17:46:19 +0000
Message-ID: <138307.patch.5e792015a034@nixpkgs.nixlore.dev>
In-Reply-To: <138307@nixpkgs.nixlore.dev>
References: <138307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138307/commits/5e792015a0348ad5b7f4745c5c010f7ba9f5931d
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Artturin@artturin.com
---
 .../applications/accessibility/squeekboard/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/accessibility/squeekboard/default.nix b/pkgs/applications/accessibility/squeekboard/default.nix
index cca36c38e771..18bcb04c65c9 100644
--- a/pkgs/applications/accessibility/squeekboard/default.nix
+++ b/pkgs/applications/accessibility/squeekboard/default.nix
@@ -14,6 +14,7 @@
 , rustPlatform
 , feedbackd
 , wrapGAppsHook
+, fetchpatch
 }:
 
 stdenv.mkDerivation rec {
@@ -37,6 +38,15 @@ stdenv.mkDerivation rec {
     sha256 = "0148ynzmapxfrlccikf20ikmi0ssbkn9fl5wi6nh6azflv50pzzn";
   };
 
+  patches = [
+    # remove when updating from 1.14.0
+    (fetchpatch {
+      name = "fix-rust-1.54-build.patch";
+      url = "https://gitlab.gnome.org/World/Phosh/squeekboard/-/commit/9cd56185c59ace535a6af26384ef6beca4423816.patch";
+      sha256 = "sha256-8rWcfhQmGiwlc2lpkRvJ95XQp1Xg7St+0K85x8nQ0mk=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
