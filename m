From: "Danil Suetin" <suetin085@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doas: add nixos tests
Date: Wed, 26 Apr 2023 20:30:01 +0000
Message-ID: <228387.patch.dddace33df38@nixpkgs.nixlore.dev>
In-Reply-To: <228387@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387/commits/dddace33df384a6e7a74c7a97326fa12a499eb13
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/doas/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/security/doas/default.nix b/pkgs/tools/security/doas/default.nix
index ad08cd8056be..ecab24d06471 100644
--- a/pkgs/tools/security/doas/default.nix
+++ b/pkgs/tools/security/doas/default.nix
@@ -4,6 +4,7 @@
 , bison
 , pam
 , libxcrypt
+, nixosTests
 
 , withPAM ? true
 , withTimestamp ? true
@@ -48,6 +49,10 @@ stdenv.mkDerivation rec {
     ++ lib.optional withPAM pam
     ++ lib.optional (!withPAM) libxcrypt;
 
+  passthru.tests = {
+    inherit (nixosTests) doas;
+  };
+
   meta = with lib; {
     description = "Executes the given command as another user";
     homepage = "https://github.com/Duncaen/OpenDoas";
