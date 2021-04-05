From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: 4.4.2 -> 4.4.3
Date: Mon, 05 Apr 2021 13:29:20 +0000
Message-ID: <118597.patch.bfcf7de5d29a@nixpkgs.nixlore.dev>
In-Reply-To: <118597@nixpkgs.nixlore.dev>
References: <118597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118597/commits/bfcf7de5d29abdf452a0272e4498c894f4173d5a
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/krita/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
index 4700b1dfbbf5..25e7f1f03028 100644
--- a/pkgs/applications/graphics/krita/default.nix
+++ b/pkgs/applications/graphics/krita/default.nix
@@ -10,11 +10,15 @@
 
 mkDerivation rec {
   pname = "krita";
-  version = "4.4.2";
+  version = "4.4.3";
 
   src = fetchurl {
-    url = "https://download.kde.org/stable/${pname}/${version}/${pname}-${version}.tar.xz";
-    sha256 = "121fjdv5phx1aqk21vx9k9vsc5k1w8s86gp6pamy2y31r2ph7r8y";
+    # FIXME: this should unconditionally be `tar.xz` but for 4.4.3 the file was actually `bzip2`
+    # compressed, rather than `xz` compressed, and nix can't deal with that well.
+    url = if version == "4.4.3"
+      then "https://download.kde.org/stable/${pname}/${version}/${pname}-${version}.tar.gz"
+      else "https://download.kde.org/stable/${pname}/${version}/${pname}-${version}.tar.xz";
+    sha256 = "0rwghzci2wn2jmisvnzs23yxc2z3d4dcx2qbbhcvjyi3q8ij61nl";
   };
 
   nativeBuildInputs = [ cmake extra-cmake-modules python3Packages.sip makeWrapper ];
