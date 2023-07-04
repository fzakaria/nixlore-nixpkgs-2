From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frr: add patch for CVE-2023-31490
Date: Tue, 04 Jul 2023 16:17:36 +0000
Message-ID: <241516.patch.46b40105c20c@nixpkgs.nixlore.dev>
In-Reply-To: <241516@nixpkgs.nixlore.dev>
References: <241516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241516/commits/46b40105c20cfe87fd1690d7ca56fa82d04c9129
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/frr/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/frr/default.nix b/pkgs/servers/frr/default.nix
index 7ba59058def4..858506b4e2b8 100644
--- a/pkgs/servers/frr/default.nix
+++ b/pkgs/servers/frr/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch
 
 # build time
 , autoreconfHook
@@ -41,6 +42,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-dK6eVYj9OIVChnR90FDTB7ow93nLLNRaOG8YEXxh8UQ=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2023-31490.patch";
+      url = "https://github.com/FRRouting/frr/commit/06431bfa7570f169637ebb5898f0b0cc3b010802.patch";
+      hash = "sha256-Ix+xOWXIjkbeIPGtddi4F2BNesx+U9uXP4b6LtCPYdM=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     bison
