From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] oatpp: fix improper prefix usage
Date: Sun, 06 Aug 2023 07:30:54 +0000
Message-ID: <247474.patch.834e934aaa18@nixpkgs.nixlore.dev>
In-Reply-To: <247474@nixpkgs.nixlore.dev>
References: <247474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247474/commits/834e934aaa1873e09eee4882f0fbbf1062c1d4c2
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/oatpp/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/oatpp/default.nix b/pkgs/development/libraries/oatpp/default.nix
index 3f554807d0d3..bbcd5bbab0c5 100644
--- a/pkgs/development/libraries/oatpp/default.nix
+++ b/pkgs/development/libraries/oatpp/default.nix
@@ -1,5 +1,6 @@
 { lib, stdenv
 , fetchFromGitHub
+, fetchpatch
 , cmake
 }:
 
@@ -14,6 +15,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-k6RPg53z9iTrrKZXOm5Ga9qxI32mHgB+4d6y+IUvJC0=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/oatpp/oatpp/pull/813/commits/c59d1ffa9383b4ca054b54a43c230ec52e1aa20c.patch";
+      hash = "sha256-F87tMLUe0j++SGDBAkaKPh1PNIk+O8VaVHM0VIKKyKQ=";
+    })
+  ];
+
   nativeBuildInputs = [ cmake ];
 
   # Tests fail on darwin. See https://github.com/NixOS/nixpkgs/pull/105419#issuecomment-735826894
