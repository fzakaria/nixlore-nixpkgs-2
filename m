From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] nanomsg: fix improper prefix usage
Date: Sun, 06 Aug 2023 07:30:55 +0000
Message-ID: <247474.patch.467a7c45f211@nixpkgs.nixlore.dev>
In-Reply-To: <247474@nixpkgs.nixlore.dev>
References: <247474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247474/commits/467a7c45f211887a113dd39ce8df178d3b6e66c1
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nanomsg/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/nanomsg/default.nix b/pkgs/development/libraries/nanomsg/default.nix
index d7b7409dad14..c485cd97f240 100644
--- a/pkgs/development/libraries/nanomsg/default.nix
+++ b/pkgs/development/libraries/nanomsg/default.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation rec {
       url = "https://github.com/nanomsg/nanomsg/commit/e3323f19579529d272cb1d55bd6b653c4f34c064.patch";
       sha256 = "URz7TAqqpKxqjgvQqNX4WNSShwiEzAvO2h0hCZ2NhVY=";
     })
+    # That PR wasn't enough - also apply https://github.com/nanomsg/nanomsg/pull/1092
+    (fetchpatch {
+      url = "https://github.com/nanomsg/nanomsg/commit/a54ccc7c98d0d36c773df7b666d93852d7e9a297.patch";
+      sha256 = "7TStLpx8WrArijiDlST381dig8N3iOkd3ZUZpMJ7TTg=";
+    })
   ];
 
   nativeBuildInputs = [ cmake ];
