From: "PoweredByPie" <poweredbypie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zls: Move zls to pkgs/development/tools/language-servers
Date: Sat, 18 Feb 2023 07:53:06 +0000
Message-ID: <216923.patch.d796cb807f79@nixpkgs.nixlore.dev>
In-Reply-To: <216923@nixpkgs.nixlore.dev>
References: <216923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216923/commits/d796cb807f795458c87dd2de389070576db85f26
X-GitHub-Login: poweredbypie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follows convention of commit e4d0f455fa2df56d852385196c377765e3758118.
---
 .../tools/language-servers/zls/default.nix    | 33 +++++++++++++++++++
 pkgs/development/tools/zls/default.nix        | 33 -------------------
 pkgs/top-level/all-packages.nix               |  8 ++---
 3 files changed, 37 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/development/tools/language-servers/zls/default.nix
 delete mode 100644 pkgs/development/tools/zls/default.nix

diff --git a/pkgs/development/tools/language-servers/zls/default.nix b/pkgs/development/tools/language-servers/zls/default.nix
new file mode 100644
index 000000000000..8cb041b90b2e
--- /dev/null
+++ b/pkgs/development/tools/language-servers/zls/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, lib, fetchFromGitHub, zig }:
+
+stdenv.mkDerivation rec {
+  pname = "zls";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "zigtools";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-MVo21qNCZop/HXBqrPcosGbRY+W69KNCc1DfnH47GsI=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ zig ];
+
+  preBuild = ''
+    export HOME=$TMPDIR
+  '';
+
+  installPhase = ''
+    zig build -Drelease-safe -Dcpu=baseline --prefix $out install
+  '';
+
+  meta = with lib; {
+    description = "Zig LSP implementation + Zig Language Server";
+    changelog = "https://github.com/zigtools/zls/releases/tag/${version}";
+    homepage = "https://github.com/zigtools/zls";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fortuneteller2k ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/zls/default.nix b/pkgs/development/tools/zls/default.nix
deleted file mode 100644
index 8cb041b90b2e..000000000000
--- a/pkgs/development/tools/zls/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ stdenv, lib, fetchFromGitHub, zig }:
-
-stdenv.mkDerivation rec {
-  pname = "zls";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "zigtools";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-MVo21qNCZop/HXBqrPcosGbRY+W69KNCc1DfnH47GsI=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [ zig ];
-
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
-
-  installPhase = ''
-    zig build -Drelease-safe -Dcpu=baseline --prefix $out install
-  '';
-
-  meta = with lib; {
-    description = "Zig LSP implementation + Zig Language Server";
-    changelog = "https://github.com/zigtools/zls/releases/tag/${version}";
-    homepage = "https://github.com/zigtools/zls";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fortuneteller2k ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bf35d5c279d..4171ef847846 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17053,6 +17053,10 @@ with pkgs;
 
   verible = callPackage ../development/tools/language-servers/verible { };
 
+  zls = callPackage ../development/tools/language-servers/zls {
+    zig = zig_0_9;
+  };
+
   ansible-later = with python3.pkgs; toPythonApplication ansible-later;
 
   ansible-lint = with python3.pkgs; toPythonApplication ansible-lint;
@@ -18876,10 +18880,6 @@ with pkgs;
 
   ytt = callPackage ../development/tools/ytt {};
 
-  zls = callPackage ../development/tools/zls {
-    zig = zig_0_9;
-  };
-
   zydis = callPackage ../development/libraries/zydis { };
 
   grabserial = callPackage ../development/tools/grabserial { };
