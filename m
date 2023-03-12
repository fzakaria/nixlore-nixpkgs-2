From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] got: 0.83 -> 0.85
Date: Sun, 12 Mar 2023 20:29:10 +0000
Message-ID: <220891.patch.11630fe58d48@nixpkgs.nixlore.dev>
In-Reply-To: <220891@nixpkgs.nixlore.dev>
References: <220891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220891/commits/11630fe58d4827a45b67edcd6f6160db67c6e58b
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/version-management/got/darwin.patch | 12 ++++++++++++
 pkgs/applications/version-management/got/default.nix | 12 +++++++++---
 2 files changed, 21 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/applications/version-management/got/darwin.patch

diff --git a/pkgs/applications/version-management/got/darwin.patch b/pkgs/applications/version-management/got/darwin.patch
new file mode 100644
index 000000000000..3d1c321a8cca
--- /dev/null
+++ b/pkgs/applications/version-management/got/darwin.patch
@@ -0,0 +1,12 @@
+diff --git a/template/template.c b/template/template.c
+index e62c9e0d..a18fc983 100644
+--- a/template/template.c
++++ b/template/template.c
+@@ -15,6 +15,7 @@
+  */
+ 
+ #include <stdio.h>
++#include <getopt.h>
+ #include <stdlib.h>
+ #include <unistd.h>
+ 
diff --git a/pkgs/applications/version-management/got/default.nix b/pkgs/applications/version-management/got/default.nix
index e601b1165f5d..f39d1f5b1240 100644
--- a/pkgs/applications/version-management/got/default.nix
+++ b/pkgs/applications/version-management/got/default.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   pname = "got";
-  version = "0.83";
+  version = "0.85";
 
   src = fetchurl {
     url = "https://gameoftrees.org/releases/portable/got-portable-${version}.tar.gz";
-    sha256 = "sha256-kNhU6OR9IUNPL72D90nhq2X5vmVW7YUmpnq/EOUvG/8=";
+    hash = "sha256-K9D7hn0WVUrJrJbRph0fJh5hAyKfxF9vNJcRlD8srqY=";
   };
 
   nativeBuildInputs = [ pkg-config bison ];
@@ -17,12 +17,18 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.isDarwin [ libossp_uuid ];
 
   preConfigure = lib.optionals stdenv.isDarwin ''
-    # The configure script assumes dependencies on Darwin are install via
+    # The configure script assumes dependencies on Darwin are installed via
     # Homebrew or MacPorts and hardcodes assumptions about the paths of
     # dependencies which fails the nixpkgs configurePhase.
     substituteInPlace configure --replace 'xdarwin' 'xhomebrew'
   '';
 
+  patches = [ ./darwin.patch ];
+
+  preBuild = ''
+    buildFlagsArray+=(CFLAGS="-DHAVE_STRLCPY=1 -DHAVE_STRLCAT=1 -DHAVE_STRNSTR=1 -DHAVE_STRMODE=1")
+  '';
+
   doInstallCheck = true;
 
   installCheckPhase = ''
