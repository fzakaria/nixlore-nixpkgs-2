From: =?utf-8?q?=C3=81tila_Saraiva?= <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] segyio: 1.9.9 -> 1.9.11
Date: Sat, 06 May 2023 04:53:00 +0000
Message-ID: <230257.patch.3f172367f7e5@nixpkgs.nixlore.dev>
In-Reply-To: <230257@nixpkgs.nixlore.dev>
References: <230257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230257/commits/3f172367f7e58189384ab364b7b273a90f15cdff
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/segyio/default.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
index ce7f9a01a567..99cc2a9f9048 100644
--- a/pkgs/development/python-modules/segyio/default.nix
+++ b/pkgs/development/python-modules/segyio/default.nix
@@ -12,15 +12,7 @@
 
 stdenv.mkDerivation rec {
   pname = "segyio";
-  version = "1.9.9";
-
-  patches = [
-    # PR https://github.com/equinor/segyio/pull/531
-    (fetchpatch {
-        url = "https://github.com/equinor/segyio/commit/628bc5e02d0f98b89fe70b072df9b8e677622e9e.patch";
-        hash = "sha256-j+vqHZNfPIh+yWBgqbGD3W04FBvFiDJKnmcC/oTk3a8=";
-    })
-  ];
+  version = "1.9.11";
 
   postPatch = ''
     # Removing unecessary build dependency
@@ -35,8 +27,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "equinor";
     repo = pname;
-    rev = version;
-    hash = "sha256-L3u5BHS5tARS2aIiQbumADkuzw1Aw4Yuav8H8tRNYNg=";
+    rev = "v${version}";
+    hash = "sha256-4izeMRgg5nJ9pRfSEMDlKSYYNWkhbKEzIz7czea6Vrc=";
   };
 
   nativeBuildInputs = [ cmake ninja python scikit-build ];
