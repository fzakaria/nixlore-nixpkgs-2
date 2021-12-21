From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/53] haskellPackages.dropbox: skip ordering dependent tests
Date: Tue, 21 Dec 2021 14:29:11 +0000
Message-ID: <151578.patch.ecb3268d0404@nixpkgs.nixlore.dev>
In-Reply-To: <151578@nixpkgs.nixlore.dev>
References: <151578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151578/commits/ecb3268d04045cd06d9a9389e1cba2fa2d598931
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 99f58342109b..c25126f8b070 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2200,5 +2200,11 @@ self: super: {
       "-p" "!/field.unexpected-value/&&!/field.missing-field/&&!/argument.unexpected-value/&&!/argument.missing-field/"
     ] ++ drv.testFlags or [];
   }) super.morpheus-graphql-core;
+  # https://github.com/SupercedeTech/dropbox-client/issues/1
+  dropbox = overrideCabal (drv: {
+    testFlags = [
+      "--skip" "/Dropbox/Dropbox aeson aeson/encodes list folder correctly/"
+    ] ++ drv.testFlags or [];
+  }) super.dropbox;
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
