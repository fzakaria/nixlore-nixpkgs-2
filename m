From: "Gabriel Arazas" <foodogsquared@foodogsquared.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libansilove: init at 1.4.1
Date: Sat, 03 Jun 2023 09:17:39 +0000
Message-ID: <235730.patch.6fc0023abe3d@nixpkgs.nixlore.dev>
In-Reply-To: <235730@nixpkgs.nixlore.dev>
References: <235730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235730/commits/6fc0023abe3d552571bbbb4320381b55d4fae434
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libansilove/default.nix         | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/libraries/libansilove/default.nix

diff --git a/pkgs/development/libraries/libansilove/default.nix b/pkgs/development/libraries/libansilove/default.nix
new file mode 100644
index 000000000000..40b1a5e5451a
--- /dev/null
+++ b/pkgs/development/libraries/libansilove/default.nix
@@ -0,0 +1,28 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, cmake
+, gd
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libansilove";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "ansilove";
+    repo = pname;
+    rev = version;
+    hash = "sha256-5ieahoxxT+7O47ZNP0hRzUOSCg9ayTqDq0soMhmVNpk=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ gd ];
+
+  meta = with lib; {
+    homepage = "https://www.ansilove.org";
+    description = "Library for converting ANSI, ASCII, and other formats to PNG";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ foo-dogsquared ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 498e2cd3799e..12e007fe9122 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21526,6 +21526,8 @@ with pkgs;
 
   libantlr3c = callPackage ../development/libraries/libantlr3c { };
 
+  libansilove = callPackage ../development/libraries/libansilove { };
+
   libaom = callPackage ../development/libraries/libaom {
     # Remove circular dependency for libavif
     libjxl = libjxl.override { buildDocs = false; };
