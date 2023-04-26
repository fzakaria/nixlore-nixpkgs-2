From: "Danil Suetin" <suetin085@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] doas-sudo-shim: add nixos tests
Date: Wed, 26 Apr 2023 20:30:00 +0000
Message-ID: <228387.patch.f99c00cdc7cd@nixpkgs.nixlore.dev>
In-Reply-To: <228387@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387/commits/f99c00cdc7cd56aa37d451104979491fc250a976
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/doas-sudo-shim/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/doas-sudo-shim/default.nix b/pkgs/tools/security/doas-sudo-shim/default.nix
index 80b913d4cc9e..a0575b59f6d2 100644
--- a/pkgs/tools/security/doas-sudo-shim/default.nix
+++ b/pkgs/tools/security/doas-sudo-shim/default.nix
@@ -10,6 +10,7 @@
 , bash
 , makeBinaryWrapper
 , doas-sudo-shim
+, nixosTests
 }:
 
 stdenv.mkDerivation rec {
@@ -41,6 +42,8 @@ stdenv.mkDerivation rec {
       ${doas-sudo-shim}/bin/sudo -h > $out
       grep -q "Execute a command as another user using doas(1)" $out
     '';
+
+    inherit (nixosTests) doas-sudo-shim;
   };
 
   meta = with lib; {
