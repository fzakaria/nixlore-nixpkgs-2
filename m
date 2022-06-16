From: "hyqhyq_3" <huangyangqi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xmake: init at 2.6.7
Date: Thu, 16 Jun 2022 13:07:43 +0000
Message-ID: <177881.patch.c0a4c7c1f10f@nixpkgs.nixlore.dev>
In-Reply-To: <177881@nixpkgs.nixlore.dev>
References: <177881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177881/commits/c0a4c7c1f10f2c72a9e307b92cb2cd624ba85916
X-GitHub-Login: hyqhyq3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/xmake/default.nix    | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/xmake/default.nix

diff --git a/pkgs/development/tools/build-managers/xmake/default.nix b/pkgs/development/tools/build-managers/xmake/default.nix
new file mode 100644
index 000000000000..448ddaec995b
--- /dev/null
+++ b/pkgs/development/tools/build-managers/xmake/default.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub }:
+stdenv.mkDerivation rec {
+  pname = "xmake";
+  version = "2.6.7";
+
+  src = fetchFromGitHub {
+    owner = "xmake-io";
+    repo = "xmake";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    sha256 = "sha256-e6V/RM07T6TCCxdIL47M9P7KiNA6v+mMOcSBZkSp3YQ=";
+  };
+
+  enableParallelBuilding = true;
+
+  installFlags = [ "prefix=${placeholder "out"}" ];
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
index d525f2e5da02..2b4b54ce0459 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16563,6 +16563,8 @@ with pkgs;
 
   xcpretty = callPackage ../development/tools/xcpretty { };
 
+  xmake = callPackage ../development/tools/build-managers/xmake { };
+
   xmlindent = callPackage ../development/web/xmlindent {};
 
   xpwn = callPackage ../development/mobile/xpwn {};
