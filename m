From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upx-unstable: init at 2022-08-23
Date: Fri, 26 Aug 2022 07:19:11 +0000
Message-ID: <188364.patch.881cca072430@nixpkgs.nixlore.dev>
In-Reply-To: <188364@nixpkgs.nixlore.dev>
References: <188364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188364/commits/881cca0724301c9288ae2f2feaafa4177d89a9c2
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/upx/unstable.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/tools/compression/upx/unstable.nix

diff --git a/pkgs/tools/compression/upx/unstable.nix b/pkgs/tools/compression/upx/unstable.nix
new file mode 100644
index 000000000000..b51ea456bfab
--- /dev/null
+++ b/pkgs/tools/compression/upx/unstable.nix
@@ -0,0 +1,14 @@
+{ lib, fetchFromGitHub, upx }:
+
+upx.overrideAttrs(oldAttrs: {
+    pname = "upx";
+    version = "unstable-2022-08-23";
+
+    src = fetchFromGitHub {
+      owner = "upx";
+      repo  = "upx";
+      rev   = "8ee39aaa34f41d4db0c28be966a7cb35e392eb79";
+      hash  = "sha256-O3f+GSjMjSRF6DyB8nHgmU2bEJeqa48N6krgJD7pj6k=";
+      fetchSubmodules = true;
+    };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b9c5cbccf78a..cb7fb934ac6b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11760,6 +11760,8 @@ with pkgs;
 
   upx = callPackage ../tools/compression/upx { };
 
+  upx-unstable = callPackage ../tools/compression/upx/unstable.nix { };
+
   uq = callPackage ../misc/uq { };
 
   uqmi = callPackage ../tools/networking/uqmi { };
