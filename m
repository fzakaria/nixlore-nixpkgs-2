From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/iay: use `mkPackageOptionMD`
Date: Thu, 05 Jan 2023 17:23:45 +0000
Message-ID: <209188.patch.941352c51356@nixpkgs.nixlore.dev>
In-Reply-To: <209188@nixpkgs.nixlore.dev>
References: <209188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209188/commits/941352c5135614f0773226e2b4b29bb58b2803e9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/iay.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/iay.nix b/nixos/modules/programs/iay.nix
index d770858c7c0d..4f8e256c78e9 100644
--- a/nixos/modules/programs/iay.nix
+++ b/nixos/modules/programs/iay.nix
@@ -6,7 +6,7 @@ let
 in {
   options.programs.iay = {
     enable = mkEnableOption (lib.mdDoc "iay");
-    package = mkPackageOption pkgs (lib.mkDoc "iay") {};
+    package = mkPackageOptionMD pkgs "iay" {};
 
     minimalPrompt = mkOption {
       type = types.bool;
