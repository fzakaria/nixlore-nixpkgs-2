From: "HariAmoor-professional" <professional@hariamoor.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] review edits and loosen version constraints
Date: Thu, 01 Jun 2023 19:19:45 +0000
Message-ID: <235441.patch.3120d4e5d06f@nixpkgs.nixlore.dev>
In-Reply-To: <235441@nixpkgs.nixlore.dev>
References: <235441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235441/commits/3120d4e5d06f0f55ba48079b2456fc790716f676
X-GitHub-Login: HariAmoor-professional
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/citus.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index 9d34bc98148c..2b7d4b4c1210 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -2,13 +2,15 @@
 
 stdenv.mkDerivation rec {
   pname = "citus";
-  version = "11.0.6";
+  version = "11.3.0";
+  # version = "11.0.6";
 
   src = fetchFromGitHub {
     owner  = "citusdata";
     repo   = "citus";
     rev    = "v${version}";
-    sha256 = "zBygZLaFUnAkDEgrdeGwnWl1y+gIK4JWmB7gW482xx8=";
+    # sha256 = "zBygZLaFUnAkDEgrdeGwnWl1y+gIK4JWmB7gW482xx8=";
+    sha256 = "e+pkKFFFIATIoODRmOGFr0yFCYo2Q7mVJJ/zbtObJ30=";
   };
 
   buildInputs = [ postgresql curl lz4 ];
@@ -18,8 +20,12 @@ stdenv.mkDerivation rec {
     mkdir -p $out
   '';
 
+  installPhase = ''
+    runHook preInstall
+  '';
+
   passthru = {
-    versionCheck = postgresql.compareVersion "11" >= 0 && postgresql.compareVersion "14" < 0;
+    versionCheck = postgresql.compareVersion "11" >= 0;
   };
 
   meta = with lib; {
