From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frr 8.5.1 -> 8.5.3
Date: Fri, 15 Sep 2023 09:42:35 +0000
Message-ID: <255261.patch.131292d95104@nixpkgs.nixlore.dev>
In-Reply-To: <255261@nixpkgs.nixlore.dev>
References: <255261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255261/commits/131292d9510401e73a879e54eed4bc168ccf7a52
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 pkgs/servers/frr/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/servers/frr/default.nix b/pkgs/servers/frr/default.nix
index 858506b4e2b8..73c7c00e8dd7 100644
--- a/pkgs/servers/frr/default.nix
+++ b/pkgs/servers/frr/default.nix
@@ -33,23 +33,15 @@
 
 stdenv.mkDerivation rec {
   pname = "frr";
-  version = "8.5.1";
+  version = "8.5.3";
 
   src = fetchFromGitHub {
     owner = "FRRouting";
     repo = pname;
     rev = "${pname}-${version}";
-    hash = "sha256-dK6eVYj9OIVChnR90FDTB7ow93nLLNRaOG8YEXxh8UQ=";
+    hash = "sha256-icqZ4a0q4tzgW5O4QEpxzRfVo+UGBL15310DdBnVPF4=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2023-31490.patch";
-      url = "https://github.com/FRRouting/frr/commit/06431bfa7570f169637ebb5898f0b0cc3b010802.patch";
-      hash = "sha256-Ix+xOWXIjkbeIPGtddi4F2BNesx+U9uXP4b6LtCPYdM=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     bison
