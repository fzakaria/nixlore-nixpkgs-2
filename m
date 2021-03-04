From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yara: rework static flag (after comments from zimbatm)
Date: Thu, 04 Mar 2021 14:17:48 +0000
Message-ID: <115084.patch.a30bbce1d45c@nixpkgs.nixlore.dev>
In-Reply-To: <115084@nixpkgs.nixlore.dev>
References: <115084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115084/commits/a30bbce1d45ca908b77d2d7a910ff9c13e5f474d
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/yara/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/security/yara/default.nix b/pkgs/tools/security/yara/default.nix
index f333ca441762..7d3a237fa1f0 100644
--- a/pkgs/tools/security/yara/default.nix
+++ b/pkgs/tools/security/yara/default.nix
@@ -7,7 +7,6 @@
 , withCrypto ? true, openssl
 , enableMagic ? true, file
 , enableCuckoo ? true, jansson
-, enableStatic ? true
 }:
 
 stdenv.mkDerivation rec {
@@ -35,7 +34,7 @@ stdenv.mkDerivation rec {
     (lib.withFeature withCrypto "crypto")
     (lib.enableFeature enableMagic "magic")
     (lib.enableFeature enableCuckoo "cuckoo")
-    (lib.enableFeature enableStatic "static")
+    (lib.enableFeature true "static")
   ];
 
   meta = with lib; {
