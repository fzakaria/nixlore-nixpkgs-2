From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rnm: init at 4.0.9
Date: Tue, 07 Feb 2023 13:41:38 +0000
Message-ID: <215131.patch.48b23c04ed03@nixpkgs.nixlore.dev>
In-Reply-To: <215131@nixpkgs.nixlore.dev>
References: <215131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215131/commits/48b23c04ed03631c4c4283658a6954093676e855
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/rnm/default.nix | 33 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/tools/filesystems/rnm/default.nix

diff --git a/pkgs/tools/filesystems/rnm/default.nix b/pkgs/tools/filesystems/rnm/default.nix
new file mode 100644
index 000000000000..69ba0270ecc0
--- /dev/null
+++ b/pkgs/tools/filesystems/rnm/default.nix
@@ -0,0 +1,33 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gmp
+, jpcre2
+, pcre2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rnm";
+  version = "4.0.9";
+
+  src = fetchFromGitHub {
+    owner = "neurobin";
+    repo = "rnm";
+    rev = "refs/tags/${version}";
+    hash = "sha256-cMWIxRuL7UCDjGr26+mfEYBPRA/dxEt0Us5qU92TelY=";
+  };
+
+  buildInputs = [
+    gmp
+    jpcre2
+    pcre2
+  ];
+
+  meta = with lib; {
+    homepage = "https://neurobin.org/projects/softwares/unix/rnm/";
+    description = "Bulk rename utility";
+    changelog = "https://github.com/neurobin/rnm/blob/${version}/ChangeLog";
+    platforms = lib.platforms.all;
+    license = licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29b02a714f17..344e1156ed1b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11174,6 +11174,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
 
+  rnm = callPackage ../tools/filesystems/rnm { };
+
   rocket = libsForQt5.callPackage ../tools/graphics/rocket { };
 
   rtabmap = libsForQt5.callPackage ../applications/video/rtabmap/default.nix {
