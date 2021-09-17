From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] emacs.pkgs.agda2-mode: fix
Date: Fri, 17 Sep 2021 13:26:14 +0000
Message-ID: <138279.patch.3f7b8b9eac8a@nixpkgs.nixlore.dev>
In-Reply-To: <138279@nixpkgs.nixlore.dev>
References: <138279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138279/commits/3f7b8b9eac8a04803762d2be2bb79ee6c93ecc5e
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/agda2-mode/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/agda2-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/agda2-mode/default.nix
index 9f010921d629..2533153bd447 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/agda2-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/agda2-mode/default.nix
@@ -4,18 +4,18 @@
 
 trivialBuild rec {
   pname = "agda-mode";
-  version = pkgs.haskellPackages.Agda.version;
+  version = haskellPackages.Agda.version;
 
   dontUnpack = true;
 
   # already byte-compiled by Agda builder
   buildPhase = ''
-    agda=`${pkgs.haskellPackages.Agda}/bin/agda-mode locate`
+    agda=`${haskellPackages.Agda}/bin/agda-mode locate`
     cp `dirname $agda`/*.el* .
   '';
 
   meta = {
-    inherit (pkgs.haskellPackages.Agda.meta) homepage license;
+    inherit (haskellPackages.Agda.meta) homepage license;
     description = "Agda2-mode for Emacs extracted from Agda package";
     longDescription = ''
       Wrapper packages that liberates init.el from `agda-mode locate` magic.
