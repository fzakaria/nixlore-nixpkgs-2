From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/78] flutter: Add libdeflate to build environment
Date: Sun, 13 Nov 2022 13:25:28 +0000
Message-ID: <201027.patch.fd46552867e2@nixpkgs.nixlore.dev>
In-Reply-To: <201027@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027/commits/fd46552867e2ce5fdb27a1c8fb27deea227c9050
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flutter/packages/libdeflate/default.nix     | 17 +++++++++++++++++
 pkgs/development/compilers/flutter/wrapper.nix  |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/development/compilers/flutter/packages/libdeflate/default.nix

diff --git a/pkgs/development/compilers/flutter/packages/libdeflate/default.nix b/pkgs/development/compilers/flutter/packages/libdeflate/default.nix
new file mode 100644
index 000000000000..c0b3cabbc9d6
--- /dev/null
+++ b/pkgs/development/compilers/flutter/packages/libdeflate/default.nix
@@ -0,0 +1,17 @@
+{ stdenv, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "libdeflate";
+  version = "1.17";
+
+  src = fetchFromGitHub {
+    owner = "ebiggers";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-tKs8feGbeodOID8FPIUc/1LfBz1p0oN1Jfkv2OnA2qc=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  outputs = [ "bin" "dev" "out" ];
+}
diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
index e20bc0497512..38ac1243e8aa 100644
--- a/pkgs/development/compilers/flutter/wrapper.nix
+++ b/pkgs/development/compilers/flutter/wrapper.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, callPackage
 , flutter
 , supportsLinuxDesktop ? stdenv.isLinux
 , makeWrapper
@@ -46,6 +47,7 @@ runCommandLocal "flutter"
       collect libepoxy.dev ++
       collect pango.dev ++
       collect libX11.dev ++
+      collect (callPackage ./packages/libdeflate { }).dev ++
       collect xorgproto
   );
 
