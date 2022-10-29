From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashrom: Drop unneeded dependencies
Date: Sat, 29 Oct 2022 22:17:33 +0000
Message-ID: <198546.patch.206c2c95409b@nixpkgs.nixlore.dev>
In-Reply-To: <198546@nixpkgs.nixlore.dev>
References: <198546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198546/commits/206c2c95409b57d658c90be9271ceea089c49dad
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libftdi1 comes with various options enabled bringing in buildtime- and
runtime dependencies that are not needed by flashrom. Thus disable them
to minimize its dependencies.

Unneeded dependencies are:

  * boost. Required for CPP support.
  * Python 3. Required for scripting support.
  * Doxygen and Graphviz. Required for generating documentation.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/tools/misc/flashrom/default.nix | 8 ++++++--
 pkgs/top-level/all-packages.nix      | 9 ++++++++-
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
index 7f52ccb9c302..2d65f800de75 100644
--- a/pkgs/tools/misc/flashrom/default.nix
+++ b/pkgs/tools/misc/flashrom/default.nix
@@ -21,8 +21,12 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config installShellFiles ];
-  buildInputs = [ libftdi1 libusb1 pciutils ]
-    ++ lib.optional jlinkSupport libjaylink;
+  buildInputs = [
+    libftdi1
+    libusb1
+    pciutils
+  ]
+  ++ lib.optional jlinkSupport libjaylink;
 
   patches = [
     # remove when updating from 1.2
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0203dd459063..fc605e982124 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6660,7 +6660,14 @@ with pkgs;
 
   flamerobin = callPackage ../applications/misc/flamerobin { };
 
-  flashrom = callPackage ../tools/misc/flashrom { };
+  flashrom = callPackage ../tools/misc/flashrom {
+    # Disable dependencies that are not needed
+    libftdi1 = libftdi1.override {
+      cppSupport = false;
+      pythonSupport = false;
+      docSupport = false;
+    };
+  };
 
   flent = python3Packages.callPackage ../applications/networking/flent { };
 
