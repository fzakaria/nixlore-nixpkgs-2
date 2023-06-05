From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] usbmuxd2: libplist 2.3.0 compatibility
Date: Mon, 05 Jun 2023 07:03:39 +0000
Message-ID: <236033.patch.1928cd302619@nixpkgs.nixlore.dev>
In-Reply-To: <236033@nixpkgs.nixlore.dev>
References: <236033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236033/commits/1928cd3026192b2d5bd86e8cc3802c2ba5e92764
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/usbmuxd2/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/usbmuxd2/default.nix b/pkgs/tools/misc/usbmuxd2/default.nix
index f4ac629d073c..18014b60371f 100644
--- a/pkgs/tools/misc/usbmuxd2/default.nix
+++ b/pkgs/tools/misc/usbmuxd2/default.nix
@@ -1,6 +1,7 @@
 { lib
 , clangStdenv
 , fetchFromGitHub
+, fetchpatch
 , autoreconfHook
 , pkg-config
 , libimobiledevice
@@ -16,7 +17,7 @@
       owner = "tihmstar";
       repo = pname;
       rev = "017d71edb0a12ff4fa01a39d12cd297d8b3d8d34";
-      sha256 = "sha256-NrSl/BeKe3wahiYTHGRVSq3PLgQfu76kHCC5ziY7cgQ=";
+      hash = "sha256-NrSl/BeKe3wahiYTHGRVSq3PLgQfu76kHCC5ziY7cgQ=";
     };
     postPatch = ''
       # Set package version so we don't require git
@@ -46,6 +47,14 @@ clangStdenv.mkDerivation rec {
     hash = "sha256-T9bt3KOJwFpdPeFuXfBhkBZNaNzix3Q3D47vASR+fVg=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "libplist-2.3.0-compatibility.patch";
+      url = "https://github.com/tihmstar/usbmuxd2/commit/e527bce2360afc22c95542f1252f94c994f45c72.patch";
+      hash = "sha256-ig4j4z2HH8gitXxZYW9fm74Ix9XmJeX2Lz9HBCuDsuk=";
+    })
+  ];
+
   postPatch = ''
     # Set package version so we don't require git
     sed -i '/AC_INIT/s/m4_esyscmd.*/${version})/' configure.ac
