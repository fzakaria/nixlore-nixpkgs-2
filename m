From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavm: use finalAttrs pattern
Date: Mon, 12 Jun 2023 17:21:21 +0000
Message-ID: <237396.patch.68401b22b416@nixpkgs.nixlore.dev>
In-Reply-To: <237396@nixpkgs.nixlore.dev>
References: <237396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237396/commits/68401b22b416c044f431221281560b48b901d746
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 084cb0f01ab76194dcdc1cb5701837ea534aa9a4)
---
 pkgs/development/interpreters/wavm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/wavm/default.nix b/pkgs/development/interpreters/wavm/default.nix
index 6e73fbdf8282..a9ed260a0fd0 100644
--- a/pkgs/development/interpreters/wavm/default.nix
+++ b/pkgs/development/interpreters/wavm/default.nix
@@ -4,14 +4,14 @@
 , cmake
 }:
 
-llvmPackages.stdenv.mkDerivation rec {
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "wavm";
   version = "2022-05-14";
 
   src = fetchFromGitHub {
     owner = "WAVM";
     repo = "WAVM";
-    rev = "nightly/${version}";
+    rev = "nightly/${finalAttrs.version}";
     hash = "sha256-SHz+oOOkwvVZucJYFSyZc3MnOAy1VatspmZmOAXYAWA=";
   };
 
@@ -23,4 +23,4 @@ llvmPackages.stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = with maintainers; [ ereslibre ];
   };
-}
+})
