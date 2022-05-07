From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/22] atl: init at 2.2.1
Date: Sat, 07 May 2022 09:38:57 +0000
Message-ID: <171934.patch.09bc16830436@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/09bc168304360c872b7f05b491dc7410e6a30627
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/atl/default.nix | 33 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/libraries/atl/default.nix

diff --git a/pkgs/development/libraries/atl/default.nix b/pkgs/development/libraries/atl/default.nix
new file mode 100644
index 000000000000..040d628f2583
--- /dev/null
+++ b/pkgs/development/libraries/atl/default.nix
@@ -0,0 +1,33 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "atl";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "GTkorvo";
+    repo = "atl";
+    rev = "v${version}";
+    sha256 = "kbFyO4nl8v4vW8pmbdfrXWHbw7ZYhaXj46svhGU8LYg=";
+  };
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+
+    # Does not handle absolute paths
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+  ];
+
+  meta = with lib; {
+    description = "Library for the creation and manipulation of lists of name/value pairs using an efficient binary representation";
+    homepage = "https://github.com/GTkorvo/atl";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ jtojnar ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 19ecdca6dc15..a2b483140d4b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16566,6 +16566,8 @@ with pkgs;
     aspell = aspell.override { searchNixProfiles = false; };
   };
 
+  atl = callPackage ../development/libraries/atl { };
+
   attr = callPackage ../development/libraries/attr { };
 
   at-spi2-core = callPackage ../development/libraries/at-spi2-core { };
