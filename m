From: "Souvik Sen" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elfio: init at 3.8
Date: Thu, 21 Jan 2021 11:56:57 +0000
Message-ID: <110322.patch.27e5228d5f1d@nixpkgs.nixlore.dev>
In-Reply-To: <110322@nixpkgs.nixlore.dev>
References: <110322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110322/commits/27e5228d5f1dd120dbc8b04401eb33c2cca44647
X-GitHub-Login: invokesus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/elfio/default.nix | 25 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/elfio/default.nix

diff --git a/pkgs/development/libraries/elfio/default.nix b/pkgs/development/libraries/elfio/default.nix
new file mode 100644
index 000000000000..8796f7712c27
--- /dev/null
+++ b/pkgs/development/libraries/elfio/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, lib, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "elfio";
+  version = "3.8";
+
+  src = fetchFromGitHub {
+    owner = "serge1";
+    repo = "ELFIO";
+    rev = "Release_${version}";
+    sha256 = "1h6q4nf19wpgzrz0wycl60s200r642jv41k1ffmqncgf92qy4yyv";
+  };
+
+  installPhase = ''
+      mkdir -p $out/include
+      cp -R ./elfio $out/include
+  '';
+
+  meta = with lib; {
+    description = "Small, header-only C++ library that provides a simple interface for reading and generating files in ELF binary format";
+    homepage = "https://serge1.github.io/ELFIO";
+    license = licenses.mit;
+    maintainers = [ teams.deshaw.members ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ecb5d9dd090..030482216dd0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13662,6 +13662,8 @@ in
 
   elf-header-real = callPackage ../development/libraries/elf-header { };
 
+  elfio = callPackage ../development/libraries/elfio { };
+
   glibc_memusage = callPackage ../development/libraries/glibc {
     withGd = true;
   };
