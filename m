From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cachix: 0.7.0 -> 0.8.0
Date: Wed, 13 Jul 2022 17:35:52 +0000
Message-ID: <181378.patch.627eebdb8757@nixpkgs.nixlore.dev>
In-Reply-To: <181378@nixpkgs.nixlore.dev>
References: <181378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181378/commits/627eebdb8757db3e6908ed30e4ebf974120783d0
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index bcce6189a755..5778c87501b0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2561,6 +2561,17 @@ self: super: {
   # 2022-03-16: strict upper bounds https://github.com/monadfix/shower/issues/18
   shower = doJailbreak (dontCheck super.shower);
 
+  cachix = overrideCabal (drv: {
+    version = "0.8.0";
+    src = pkgs.fetchFromGitHub {
+      owner = "cachix";
+      repo = "cachix";
+      rev = "v0.8.0";
+      sha256 = "sha256-Dt8CtBh077c7fqCySASr3vR2cmVr3EZWJhibZkfZqRk=";
+    };
+    postUnpack = "sourceRoot=$sourceRoot/cachix";
+  }) super.cachix;
+
   # The shipped Setup.hs file is broken.
   csv = overrideCabal (drv: { preCompileBuildDriver = "rm Setup.hs"; }) super.csv;
 
