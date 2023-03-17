From: "mar-jac" <marjac@meta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tmpreaper: init at 1.6.17
Date: Fri, 17 Mar 2023 21:20:33 +0000
Message-ID: <221724.patch.69425e7a49ce@nixpkgs.nixlore.dev>
In-Reply-To: <221724@nixpkgs.nixlore.dev>
References: <221724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221724/commits/69425e7a49ce91e80780ce8b97a609d1ea103048
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package provides a program that can be used to clean out temporary-file directories.
---
 pkgs/tools/misc/tmpreaper/default.nix | 29 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/tmpreaper/default.nix

diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
new file mode 100644
index 000000000000..0bcb7766d3c6
--- /dev/null
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchurl, autoconf, automake }:
+
+let
+  inherit (stdenv.lib) optional;
+  sha256-default = "1ca94d156eb68160ec9b6ed8b97d70fbee996de21437f0cf7d0c3b46709fecbc";
+in
+stdenv.mkDerivation rec {
+  pname = "tmpreaper";
+  version = "1.6.17";
+
+  buildInputs = [ autoconf automake ];
+
+  installPhase = ''
+    mkdir -p $out/sbin
+    cp tmpreaper $out/sbin
+    mkdir -p $out/share/man/man8
+    cp tmpreaper.8 $out/share/man/man8
+  '';
+
+  doCheck = false;
+
+  src = fetchurl {
+    url = "https://deb.debian.org/debian/pool/main/t/tmpreaper/tmpreaper_${version}.tar.gz";
+    sha256 = sha256-default;
+  };
+  homepage = "https://packages.debian.org/sid/tmpreaper";
+  description = "Clean up files in directories based on their age";
+  license = "GPL-2.0-only";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f6213897591f..1f6c0f1b6df1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12798,6 +12798,8 @@ with pkgs;
 
   tmpwatch = callPackage ../tools/misc/tmpwatch  { };
 
+  tmpreaper = callPackage ../tools/misc/tmpreaper  { };
+
   tmpmail = callPackage ../applications/networking/tmpmail { };
 
   tmux = callPackage ../tools/misc/tmux { };
