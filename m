From: "P. R. d. O" <d.ol.rod@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] btnx-config: init at 2020-12-28
Date: Sat, 16 Jan 2021 17:53:36 +0000
Message-ID: <109554.patch.8c50c1ed1a65@nixpkgs.nixlore.dev>
In-Reply-To: <109554@nixpkgs.nixlore.dev>
References: <109554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109554/commits/8c50c1ed1a65ea6361c1131115ab9e888bf675fd
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/btnx-config/default.nix | 39 +++++++++++++++++++
 pkgs/tools/inputmethods/btnx/default.nix      | 24 ------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 40 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/applications/misc/btnx-config/default.nix
 delete mode 100644 pkgs/tools/inputmethods/btnx/default.nix

diff --git a/pkgs/applications/misc/btnx-config/default.nix b/pkgs/applications/misc/btnx-config/default.nix
new file mode 100644
index 000000000000..091b63a7cf2d
--- /dev/null
+++ b/pkgs/applications/misc/btnx-config/default.nix
@@ -0,0 +1,39 @@
+{ lib, stdenv, fetchFromGitHub, pkgconfig, libdaemon, gtk2 }:
+
+let
+  btnx = stdenv.mkDerivation rec {
+    pname = "btnx";
+    version = "2019-07-11";
+    src = fetchFromGitHub {
+      owner = "cdobrich";
+      repo = pname;
+      rev = "ef3f5b9aca798213427831a94ed64ed652438470";
+      sha256 = "1a6sl6d403bd049ds1i0hbkc0q6lh34a0hk2i3ms1jcyazca284r";
+    };
+    nativeBuildInputs = [ pkgconfig ];
+    buildInputs = [ libdaemon ];
+  };
+in
+
+stdenv.mkDerivation rec {
+  pname = "btnx-config";
+  version = "2020-12-28";
+
+  src = fetchFromGitHub {
+    owner = "cdobrich";
+    repo = pname;
+    rev = "bbd99f5990de4a2c0d8ebcf5261867b1b5175ea6";
+    sha256 = "1mb8dgghidsdr0nrbr3l0nm4x7lcpxbf07j35bn3kbjgvzlmbsb1";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  buildInputs = [ btnx gtk2 ];
+
+  meta = with lib; {
+    homepage = "https://github.com/cdobrich/btnx-config";
+    description = "GUI tool for btnx, daemon that sniffs events from the mouse event handler";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ wolfangaukang ];
+  };
+}
diff --git a/pkgs/tools/inputmethods/btnx/default.nix b/pkgs/tools/inputmethods/btnx/default.nix
deleted file mode 100644
index 0a24259b7ef6..000000000000
--- a/pkgs/tools/inputmethods/btnx/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, libdaemon }:
-
-stdenv.mkDerivation rec {
-  pname = "btnx";
-  version = "2019-07-11";
-
-  src = fetchFromGitHub {
-    owner = "cdobrich";
-    repo = pname;
-    rev = "ef3f5b9aca798213427831a94ed64ed652438470";
-    sha256 = "1a6sl6d403bd049ds1i0hbkc0q6lh34a0hk2i3ms1jcyazca284r";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libdaemon ];
-
-  meta = with lib; {
-    homepage = "https://github.com/cdobrich/btnx";
-    description = "Daemon that sniffs events from the mouse event handler";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ wolfangaukang ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ca94d6181fd..ec64c07b9cc8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -176,7 +176,7 @@ in
 
   buildMaven = callPackage ../build-support/build-maven.nix {};
 
-  btnx = callPackage ../tools/inputmethods/btnx { };
+  btnx-config = callPackage ../applications/misc/btnx-config { };
 
   castget = callPackage ../applications/networking/feedreaders/castget { };
 
