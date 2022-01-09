From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdal: add patch for CVE-2021-45943
Date: Sun, 09 Jan 2022 00:42:27 +0000
Message-ID: <154080.patch.f52bf3e2305d@nixpkgs.nixlore.dev>
In-Reply-To: <154080@nixpkgs.nixlore.dev>
References: <154080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154080/commits/f52bf3e2305da839d6e721fe4e12b7344dd8dfcc
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdal/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index 62735dfa9b0c..848c3360f561 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -18,6 +18,14 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "source/gdal";
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2021-45943.patch";
+      url = "https://github.com/OSGeo/gdal/commit/1ca6a3e5168c200763fa46d8aa7e698d0b757e7e.patch";
+      sha256 = "0iimmlz3r1hfpkkh69z63483gglnmmwbg9j35sz8fac488irlnnn";
+    })
+  ];
+
   nativeBuildInputs = [ autoreconfHook pkg-config unzip ];
 
   buildInputs = [
