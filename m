From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] tde.mkTDEComponent: init
Date: Mon, 26 Jun 2023 15:11:17 +0000
Message-ID: <239953.patch.c004dcfa06f8@nixpkgs.nixlore.dev>
In-Reply-To: <239953@nixpkgs.nixlore.dev>
References: <239953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239953/commits/c004dcfa06f836d321bf00cf4fd9c0349809a20f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a function that takes a TDE component and returns data suitable for a
`mkDerivation` prototype.

The idea is that the TDE components are grouped in a single machine-generated
file, `sources.nix`; this function extracts the desired component from it.
---
 pkgs/desktops/tde/default.nix            |  7 +++++++
 pkgs/desktops/tde/make-tde-component.nix | 26 ++++++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/desktops/tde/make-tde-component.nix

diff --git a/pkgs/desktops/tde/default.nix b/pkgs/desktops/tde/default.nix
index c58be7fc5883..76282c6de5ca 100644
--- a/pkgs/desktops/tde/default.nix
+++ b/pkgs/desktops/tde/default.nix
@@ -6,4 +6,11 @@
 lib.makeScope pkgs.newScope (self: let
   inherit (self) callPackage;
 in {
+  # Helpers
+
+  mkTDEComponent = import ./make-tde-component.nix {
+    inherit lib;
+    inherit (pkgs) fetchurl;
+  };
+
 })
diff --git a/pkgs/desktops/tde/make-tde-component.nix b/pkgs/desktops/tde/make-tde-component.nix
new file mode 100644
index 000000000000..f083144d00c1
--- /dev/null
+++ b/pkgs/desktops/tde/make-tde-component.nix
@@ -0,0 +1,26 @@
+{ lib
+, fetchurl
+}:
+
+{ pname
+, version
+, group
+, hash
+}:
+
+{
+  inherit pname version;
+
+  src = fetchurl {
+    url = "mirror://tde/releases/R${version}/main/${group}/${pname}-trinity-${version}.tar.xz";
+    inherit hash;
+  };
+
+  meta = {
+    homepage = "https://trinitydesktop.org/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = lib.teams.tde.members;
+    platforms = lib.platforms.unix;
+    badPlatforms = lib.platforms.darwin;
+  };
+}
