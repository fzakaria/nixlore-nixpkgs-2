From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heisenbridge: 1.1.1 -> 1.1.2
Date: Tue, 21 Sep 2021 20:36:58 +0000
Message-ID: <138841.patch.f661c05a11fe@nixpkgs.nixlore.dev>
In-Reply-To: <138841@nixpkgs.nixlore.dev>
References: <138841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138841/commits/f661c05a11fe2984ecf8e2c50274ad58f9e301a6
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/heisenbridge/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/heisenbridge/default.nix b/pkgs/servers/heisenbridge/default.nix
index 04748f49a4c8..620cf5209ee4 100644
--- a/pkgs/servers/heisenbridge/default.nix
+++ b/pkgs/servers/heisenbridge/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "heisenbridge";
-  version = "1.1.1";
+  version = "1.1.2";
 
   # Use the release tarball because it has the version set correctly using the
   # version.txt file.
   src = fetchurl {
-    url = "https://github.com/hifi/heisenbridge/releases/download/v${version}/heisenbridge-v${version}.tar.gz";
-    sha256 = "sha256-thI3NYYnLHmlfs5mmH2SQcREBLWtnilYlxriKWnamPM=";
+    url = "https://github.com/hifi/heisenbridge/releases/download/v${version}/heisenbridge-${version}.tar.gz";
+    sha256 = "sha256-hY0dB4QT9W18ubUytvJwRUWKpNQMpyYdSLbmu+c8BCo=";
   };
 
   propagatedBuildInputs = with python3Packages; [
@@ -17,8 +17,6 @@ python3Packages.buildPythonPackage rec {
     pyyaml
   ];
 
-  checkInputs = [ python3Packages.pytestCheckHook ];
-
   meta = with lib; {
     description = "A bouncer-style Matrix-IRC bridge.";
     homepage = "https://github.com/hifi/heisenbridge";
