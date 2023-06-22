From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] linthesia: 0.8.0 -> unstable-2023-05-23
Date: Thu, 22 Jun 2023 12:16:25 +0000
Message-ID: <239186.patch.563c856ea8a1@nixpkgs.nixlore.dev>
In-Reply-To: <239186@nixpkgs.nixlore.dev>
References: <239186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239186/commits/563c856ea8a1fdcafb07e6372161be81f3782ba4
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/linthesia/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/linthesia/default.nix b/pkgs/games/linthesia/default.nix
index 32a0902403ca..c95d81387534 100644
--- a/pkgs/games/linthesia/default.nix
+++ b/pkgs/games/linthesia/default.nix
@@ -4,7 +4,6 @@
 , SDL2_ttf
 , alsa-lib
 , fetchFromGitHub
-, fetchpatch2
 , glibmm
 , gtk3
 , libGL
@@ -20,23 +19,15 @@
 
 stdenv.mkDerivation rec {
   pname = "linthesia";
-  version = "0.8.0";
+  version = "unstable-2023-05-23";
 
   src = fetchFromGitHub {
     owner = "linthesia";
     repo = "linthesia";
-    rev = version;
-    sha256 = "sha256-bdW0RlV14ttnK8NizfNfXmZ7zlJOqZCpVvt8vT2Pjys=";
+    rev = "1f2701241f8865c2f5c14a97b81ae64884cf0396";
+    sha256 = "sha256-3uPcpDUGtAGW9q/u8Cn+0bNqikII1Y/a0PKARW/5nao=";
   };
 
-  patches = [
-    # fix: text looks garbled with SDL2_ttf 2.0.18
-    (fetchpatch2 {
-      url = "https://github.com/linthesia/linthesia/commit/bd647270b3bdf79a9af6ac1e2203c9e860d16c58.patch";
-      hash = "sha256-hNal0eVfikRSpW+MOfpKvnWXrEJgIXHPAtNPB9SvHVU=";
-    })
-  ];
-
   postPatch = ''
     patchShebangs meson_post_install.py
   '';
