From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skopeo: fix version
Date: Wed, 01 Feb 2023 22:17:13 +0000
Message-ID: <214059.patch.3772d88474bd@nixpkgs.nixlore.dev>
In-Reply-To: <214059@nixpkgs.nixlore.dev>
References: <214059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214059/commits/3772d88474bd2f8e806161ef874479068c8abe37
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/skopeo/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/tools/skopeo/default.nix b/pkgs/development/tools/skopeo/default.nix
index 08bcde3ae510..c7a2f34b9f7e 100644
--- a/pkgs/development/tools/skopeo/default.nix
+++ b/pkgs/development/tools/skopeo/default.nix
@@ -2,6 +2,7 @@
 , stdenv
 , buildGoModule
 , fetchFromGitHub
+, fetchpatch
 , gpgme
 , lvm2
 , btrfs-progs
@@ -25,6 +26,15 @@ buildGoModule rec {
     hash = "sha256-P556Is03BeC0Tf+kNv+Luy0KASgTXsyZ/MrPaPFUHE8=";
   };
 
+  patches = [
+    # revert version to 1.11.0 (remove in next release)
+    (fetchpatch {
+      url = "https://github.com/containers/skopeo/commit/cc958d3e5d47cb71f60f8882f10ef041605e1a32.patch";
+      revert = true;
+      hash = "sha256-ZmwbJnfYTDl9LYU0Y3COeOs7d5OVigTpct57CkNU6Gg=";
+    })
+  ];
+
   outputs = [ "out" "man" ];
 
   vendorHash = null;
