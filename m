From: "Akhil Indurti" <aindurti@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antic: init at 0.2.5
Date: Sun, 08 Jan 2023 08:22:52 +0000
Message-ID: <209644.patch.441c9277efa1@nixpkgs.nixlore.dev>
In-Reply-To: <209644@nixpkgs.nixlore.dev>
References: <209644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209644/commits/441c9277efa16c3cc55e002ffe5bddac833ee32b
X-GitHub-Login: smasher164
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/antic/default.nix | 41 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/libraries/antic/default.nix

diff --git a/pkgs/development/libraries/antic/default.nix b/pkgs/development/libraries/antic/default.nix
new file mode 100644
index 000000000000..5a8e00d90f5a
--- /dev/null
+++ b/pkgs/development/libraries/antic/default.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, mpir
+, gmp
+, mpfr
+, flint
+}:
+
+stdenv.mkDerivation rec {
+  pname = "antic";
+  version = "0.2.5";
+
+  src = fetchFromGitHub {
+    owner = "flintlib";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-bQ2VvCS+lGro5qxs+qBz3RpUenxQTmTr+lm9BFZWYts=";
+  };
+
+  buildInputs = [ mpir gmp mpfr flint ];
+
+  configureFlags = [
+    "--with-gmp=${gmp}"
+    "--with-mpir=${mpir}"
+    "--with-mpfr=${mpfr}"
+    "--with-flint=${flint}"
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "An algebraic number theory library";
+    homepage = "https://github.com/flintlib/antic";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ smasher164 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d2827699754..5a7d30cb3293 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18553,6 +18553,8 @@ with pkgs;
 
   ansi2html = with python3.pkgs; toPythonApplication ansi2html;
 
+  antic = callPackage ../development/libraries/antic {};
+
   anttweakbar = callPackage ../development/libraries/AntTweakBar { };
 
   appstream = callPackage ../development/libraries/appstream { };
