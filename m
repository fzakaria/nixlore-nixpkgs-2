From: "ckie" <git-525ff67@ckie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hp-printer-app: init at unstable-2022-05-04
Date: Wed, 04 May 2022 10:13:35 +0000
Message-ID: <171515.patch.3514b45ef675@nixpkgs.nixlore.dev>
In-Reply-To: <171515@nixpkgs.nixlore.dev>
References: <171515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171515/commits/3514b45ef6756eb3a32b7ef466bacfb239ac0249
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't *fully* work for my printer yet but it does connect, get
the device name and attempt to print (without anything coming out though..)
---
 .../0001-fix-glibc-2.34-compat.patch          | 25 ++++++++++++++++
 .../printing/hp-printer-app/default.nix       | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/applications/printing/hp-printer-app/0001-fix-glibc-2.34-compat.patch
 create mode 100644 pkgs/applications/printing/hp-printer-app/default.nix

diff --git a/pkgs/applications/printing/hp-printer-app/0001-fix-glibc-2.34-compat.patch b/pkgs/applications/printing/hp-printer-app/0001-fix-glibc-2.34-compat.patch
new file mode 100644
index 000000000000..f3f1210dd7bb
--- /dev/null
+++ b/pkgs/applications/printing/hp-printer-app/0001-fix-glibc-2.34-compat.patch
@@ -0,0 +1,25 @@
+From f7f453bc5de85ca8e4861b596390e4732e6a404c Mon Sep 17 00:00:00 2001
+From: ckie <git-525ff67@ckie.dev>
+Date: Wed, 4 May 2022 10:50:12 +0300
+Subject: [PATCH] fix glibc 2.34 compat
+
+---
+ Makefile | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Makefile b/Makefile
+index d4c9324..1fd1972 100644
+--- a/Makefile
++++ b/Makefile
+@@ -27,7 +27,7 @@ unitdir 	=	`pkg-config --variable=systemdsystemunitdir systemd`
+ CSFLAGS		=	-s "$${CODESIGN_IDENTITY:=-}" --timestamp -o runtime
+ OPTIM		=	-g
+ CFLAGS		=	$(CPPFLAGS) $(OPTIM)
+-CPPFLAGS	=	'-DVERSION="$(VERSION)"' `cups-config --cflags` `pkg-config --cflags pappl`
++CPPFLAGS	=	'-DVERSION="$(VERSION)"' `cups-config --cflags` `pkg-config --cflags pappl -D_FILE_OFFSET_BITS=64`
+ ICONS		=	\
+ 			icons/hp-deskjet-lg.png \
+ 			icons/hp-deskjet-md.png \
+-- 
+2.35.1
+
diff --git a/pkgs/applications/printing/hp-printer-app/default.nix b/pkgs/applications/printing/hp-printer-app/default.nix
new file mode 100644
index 000000000000..ee9fd060ced0
--- /dev/null
+++ b/pkgs/applications/printing/hp-printer-app/default.nix
@@ -0,0 +1,29 @@
+{ lib, stdenv, fetchFromGitHub, cups, pappl, pkg-config }:
+
+stdenv.mkDerivation rec {
+  pname = "hp-printer-app";
+  version = "unstable-2022-05-04";
+
+  src = fetchFromGitHub {
+    owner = "michaelrsweet";
+    repo = pname;
+    rev = "fe874c0ed080968ccb6c09c3d764d2f5e05655b0";
+    sha256 = "sha256-OYVdiQoC3w0Ve614RGHlnwh9X7utzzzCZxMaILolaTQ=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ pappl cups ];
+
+  NIX_LDFLAGS = "-lm";
+  makeFlags = "prefix=${placeholder "out"}";
+
+  meta = with lib; {
+    description =
+      "Example printer application for HP PCL printers using PAPPL";
+    homepage = "https://github.com/michaelrsweet/${pname}";
+    license = licenses.asl20;
+    platforms =
+      platforms.linux; # should also work for darwin, but requires additional work
+    maintainers = with maintainers; [ ckie ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5aca0f5950a7..4f46f6e4101b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2312,6 +2312,8 @@ with pkgs;
 
   hp2p = callPackage ../tools/networking/hp2p { };
 
+  hp-printer-app = callPackage ../applications/printing/hp-printer-app { };
+
   hpe-ltfs = callPackage ../tools/backup/hpe-ltfs { };
 
   http2tcp = callPackage ../tools/networking/http2tcp { };
