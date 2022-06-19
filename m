From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] avahi: support prefixed (native) pkg-config
Date: Sun, 19 Jun 2022 15:21:25 +0000
Message-ID: <178255.patch.db922f8935bc@nixpkgs.nixlore.dev>
In-Reply-To: <178255@nixpkgs.nixlore.dev>
References: <178255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178255/commits/db922f8935bc870c826785dcc100fbda5aeeb663
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/avahi/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/avahi/default.nix b/pkgs/development/libraries/avahi/default.nix
index 0381146988a0..c961d8c8d2f0 100644
--- a/pkgs/development/libraries/avahi/default.nix
+++ b/pkgs/development/libraries/avahi/default.nix
@@ -87,9 +87,12 @@ stdenv.mkDerivation rec {
     ./CVE-2023-38469.patch
   ];
 
-  depsBuildBuild = [
-    pkg-config
-  ];
+  postPatch = ''
+    # HACK: needed because configure doesn't enable cross-compile mode when build == host.
+    # Required when pkg-config is prefixed with targetPrefix.
+    substituteInPlace configure \
+      --replace "pkg-config" "$PKG_CONFIG"
+  '';
 
   nativeBuildInputs = [
     pkg-config
@@ -118,6 +121,8 @@ stdenv.mkDerivation rec {
     dbus-python
   ]);
 
+  configurePlatforms = [ "build" "host" ];
+
   configureFlags = [
     "--disable-gdbm"
     "--disable-mono"
