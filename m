From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpuid2cpuflags: init at version 12
Date: Sun, 21 May 2023 09:45:41 +0000
Message-ID: <233195.patch.4046ed0398df@nixpkgs.nixlore.dev>
In-Reply-To: <233195@nixpkgs.nixlore.dev>
References: <233195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233195/commits/4046ed0398df9fd17e3fb138efa5de1f54d7f94e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/projg2/cpuid2cpuflags
---
 .../linux/cpuid2cpuflags/default.nix          | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/os-specific/linux/cpuid2cpuflags/default.nix

diff --git a/pkgs/os-specific/linux/cpuid2cpuflags/default.nix b/pkgs/os-specific/linux/cpuid2cpuflags/default.nix
new file mode 100644
index 000000000000..8fb7b1cb8781
--- /dev/null
+++ b/pkgs/os-specific/linux/cpuid2cpuflags/default.nix
@@ -0,0 +1,19 @@
+{ lib, stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "cpuid2cpuflags";
+  version = "12";
+
+  src = fetchurl {
+    url =
+      "https://github.com/projg2/${pname}/releases/download/v${version}/${pname}-${version}.tar.bz2";
+    sha256 = "sha256-nTf6BDFqNgFqoUuebbnbEgF7/F+gY93n5noY5NSHk9I=";
+  };
+
+  meta = {
+    description = "Tool to generate Gentoo CPU_FLAGS_* for your CPU";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ ehmry ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbca18144b4e..d3c01979f753 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3213,6 +3213,8 @@ with pkgs;
 
   cpuid = callPackage ../os-specific/linux/cpuid { };
 
+  cpuid2cpuflags = callPackage ../os-specific/linux/cpuid2cpuflags { };
+
   msr = callPackage ../os-specific/linux/msr { };
 
   ctre = callPackage ../development/libraries/ctre { };
