From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavm: use finalAttrs pattern
Date: Fri, 09 Jun 2023 23:11:46 +0000
Message-ID: <236945.patch.084cb0f01ab7@nixpkgs.nixlore.dev>
In-Reply-To: <236945@nixpkgs.nixlore.dev>
References: <236945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236945/commits/084cb0f01ab76194dcdc1cb5701837ea534aa9a4
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
