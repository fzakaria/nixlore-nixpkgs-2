From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_meson:_0.57.1_=E2=86=92_0.58.1?=
Date: Fri, 28 May 2021 21:21:15 +0000
Message-ID: <124806.patch.277d025f7c6c@nixpkgs.nixlore.dev>
In-Reply-To: <124806@nixpkgs.nixlore.dev>
References: <124806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124806/commits/277d025f7c6cde258a6992244194187fe0213d1a
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mesonbuild.com/Release-notes-for-0-58-0.html
---
 pkgs/development/tools/build-managers/meson/default.nix | 5 ++---
 pkgs/os-specific/linux/systemd/default.nix              | 7 +++++++
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
index de82609a5486..0c4ecb308ac3 100644
--- a/pkgs/development/tools/build-managers/meson/default.nix
+++ b/pkgs/development/tools/build-managers/meson/default.nix
@@ -3,17 +3,16 @@
 
 , writeTextDir
 , substituteAll
-, fetchpatch
 , installShellFiles
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "meson";
-  version = "0.57.1";
+  version = "0.58.1";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "19n8alcpzv6npgp27iqljkmvdmr7s2c7zm8y997j1nlvpa1cgqbj";
+    sha256 = "0padn0ykwz8azqiwkhi8p97bl742y8lsjbv0wpqpkkrgcvda6i1i";
   };
 
   patches = [
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index c13f97fcde74..65e0cbeb3d29 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -157,6 +157,13 @@ stdenv.mkDerivation {
       url = "https://github.com/systemd/systemd/commit/ab1aa6368a883bce88e3162fee2bea14aacedf23.patch";
       sha256 = "1b280l5jrjsg8qhsang199mpqjhkpix4c8bm3blknjnq9iv43add";
     })
+
+    # Fix build with meson ≥ 0.57.2.
+    # https://github.com/systemd/systemd/pull/19297
+    (fetchpatch {
+      url = "https://github.com/systemd/systemd/commit/7c5fd25119a495009ea62f79e5daec34cc464628.patch";
+      sha256 = "qWD6vEijh8yVBES0GSlt40wh34X1h3fX1eag73lT3z8=";
+    })
   ];
 
   postPatch = ''
