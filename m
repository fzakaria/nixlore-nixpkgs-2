From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urn-timer: switch to maintained fork, unstable-2017-08-20 -> unstable-2023-03-18
Date: Sun, 19 Mar 2023 16:39:09 +0000
Message-ID: <222041.patch.005aff9d84da@nixpkgs.nixlore.dev>
In-Reply-To: <222041@nixpkgs.nixlore.dev>
References: <222041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222041/commits/005aff9d84da2704e5bb68db0fd3be057ed360f9
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/urn-timer/default.nix | 34 ++++++++-------------------
 1 file changed, 10 insertions(+), 24 deletions(-)

diff --git a/pkgs/tools/misc/urn-timer/default.nix b/pkgs/tools/misc/urn-timer/default.nix
index 83dad9ebe7f8..e871bb758b8b 100644
--- a/pkgs/tools/misc/urn-timer/default.nix
+++ b/pkgs/tools/misc/urn-timer/default.nix
@@ -1,6 +1,5 @@
 { lib, stdenv
 , fetchFromGitHub
-, fetchpatch
 , unstableGitUpdater
 , xxd
 , pkg-config
@@ -12,32 +11,18 @@
 
 stdenv.mkDerivation {
   pname = "urn-timer";
-  version = "unstable-2017-08-20";
+  version = "unstable-2023-03-18";
 
   src = fetchFromGitHub {
-    owner = "3snowp7im";
+    owner = "paoloose";
     repo = "urn";
-    rev = "246a7a642fa7a673166c1bd281585d0fc22e75b2";
-    sha256 = "0bniwf3nhsqapsss9m9y9ylh38v6v7q45999wa1qcsddpa72k0i0";
-    fetchSubmodules = true;
+    rev = "09c075607a6e26307665b45095e133d6805f0aeb";
+    hash = "sha256-0/V1KQxwHhpcruEsll0+JNtgT/6vEkpt+ff3SlsHYr8=";
   };
 
-  patches = [
-    # https://github.com/3snowp7im/urn/pull/50
-    (fetchpatch {
-      name = "stop-hardcoding-prefix";
-      url = "https://github.com/3snowp7im/urn/commit/6054ee62dcd6095e31e8fb2a229155dbbcb39f68.patch";
-      sha256 = "1xdkylbqlqjwqx4pb9v1snf81ag7b6q8vybirz3ibsv6iy79v9pk";
-    })
-    # https://github.com/3snowp7im/urn/pull/53
-    (fetchpatch {
-      name = "create-installation-directories";
-      url = "https://github.com/3snowp7im/urn/commit/fb032851b9c5bebb5066d306f5366f0be34f0797.patch";
-      sha256 = "0jjhcz4n8bm3hl56rvjzkvxr6imc05qlyavzjrlafa19hf036g4a";
-    })
-  ];
-
-  postPatch = ''substituteInPlace GNUmakefile --replace 'rsync -a --exclude=".*"' 'cp -r' '';
+  postPatch = ''
+    substituteInPlace Makefile --replace 'rsync -a --exclude=".*"' 'cp -r'
+  '';
 
   nativeBuildInputs = [
     xxd
@@ -54,13 +39,14 @@ stdenv.mkDerivation {
   makeFlags = [ "PREFIX=$(out)" ];
 
   passthru.updateScript = unstableGitUpdater {
-    url = "https://github.com/3snowp7im/urn.git";
+    url = "https://github.com/paoloose/urn.git";
   };
 
   meta = with lib; {
-    homepage = "https://github.com/3snowp7im/urn";
+    homepage = "https://github.com/paoloose/urn";
     description = "Split tracker / timer for speedrunning with GTK+ frontend";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ fgaz ];
+    mainProgram = "urn-gtk";
   };
 }
