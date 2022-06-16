From: "Yangqi Huang" <huangyangqi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xmake: init at 2.6.7
Date: Thu, 16 Jun 2022 13:03:58 +0000
Message-ID: <177879.patch.a21684450710@nixpkgs.nixlore.dev>
In-Reply-To: <177879@nixpkgs.nixlore.dev>
References: <177879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177879/commits/a21684450710e3367c8c7d4d2b4b9d3795bfec7b
X-GitHub-Login: hyqhyq3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/xmake/default.nix    | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/xmake/default.nix

diff --git a/pkgs/development/tools/build-managers/xmake/default.nix b/pkgs/development/tools/build-managers/xmake/default.nix
new file mode 100644
index 000000000000..993cebab9c3f
--- /dev/null
+++ b/pkgs/development/tools/build-managers/xmake/default.nix
@@ -0,0 +1,30 @@
+{ lib, stdenv, fetchgit
+# optional list of extra waf tools, e.g. `[ "doxygen" "pytest" ]`
+
+}:
+let
+in
+stdenv.mkDerivation rec {
+  pname = "xmake";
+  version = "2.6.7";
+
+  src = fetchgit {
+    url = "https://github.com/xmake-io/xmake";
+    rev = "v${version}";
+    sha256 = "sha256-e6V/RM07T6TCCxdIL47M9P7KiNA6v+mMOcSBZkSp3YQ=";
+  };
+
+  enableParallelBuilding = true;
+
+  installPhase = ''
+    make install prefix=$out
+  '';
+
+  meta = with lib; {
+    description = "A cross-platform build utility based on Lua";
+    homepage    = "https://xmake.io/";
+    license     = licenses.asl20;
+    platforms   = platforms.all;
+    maintainers = with maintainers; [ hyqhyq3 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09faa28ac730..806c69e1a0e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16547,6 +16547,8 @@ with pkgs;
 
   xcpretty = callPackage ../development/tools/xcpretty { };
 
+  xmake = callPackage ../development/tools/build-managers/xmake { };
+
   xmlindent = callPackage ../development/web/xmlindent {};
 
   xpwn = callPackage ../development/mobile/xpwn {};
