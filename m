From: "mar-jac" <marjac@meta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] tmpreaper: init at 1.6.17
Date: Fri, 24 Mar 2023 21:26:18 +0000
Message-ID: <222953.patch.a0ae47b7e4e5@nixpkgs.nixlore.dev>
In-Reply-To: <222953@nixpkgs.nixlore.dev>
References: <222953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222953/commits/a0ae47b7e4e5b90db227e863cd422bdf14cca08d
X-GitHub-Login: mar-jac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package provides a program that can be used to clean out temporary-file directories.
---
 pkgs/tools/misc/tmpreaper/default.nix | 34 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/tools/misc/tmpreaper/default.nix

diff --git a/pkgs/tools/misc/tmpreaper/default.nix b/pkgs/tools/misc/tmpreaper/default.nix
new file mode 100644
index 000000000000..e9ad48411350
--- /dev/null
+++ b/pkgs/tools/misc/tmpreaper/default.nix
@@ -0,0 +1,34 @@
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
+
+  meta = {
+    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
+    homepage = "https://packages.debian.org/sid/tmpreaper";
+    description = "Clean up files in directories based on their age";
+    license = "GPL-2.0-only";
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 50232a2abedb..faced67138e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12824,6 +12824,8 @@ with pkgs;
 
   tmpwatch = callPackage ../tools/misc/tmpwatch  { };
 
+  tmpreaper = callPackage ../tools/misc/tmpreaper { };
+
   tmpmail = callPackage ../applications/networking/tmpmail { };
 
   tmux = callPackage ../tools/misc/tmux { };
