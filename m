From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] https://github.com/NixOS/nixpkgs/pull/208685#discussion_r1068277251
Date: Thu, 12 Jan 2023 19:47:30 +0000
Message-ID: <210416.patch.31c5884344ee@nixpkgs.nixlore.dev>
In-Reply-To: <210416@nixpkgs.nixlore.dev>
References: <210416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210416/commits/31c5884344ee6397faf95daf43a827a35a4bca62
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firmware/ath9k/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/firmware/ath9k/default.nix b/pkgs/os-specific/linux/firmware/ath9k/default.nix
index 02f75dea2446..68ef5faf80d9 100644
--- a/pkgs/os-specific/linux/firmware/ath9k/default.nix
+++ b/pkgs/os-specific/linux/firmware/ath9k/default.nix
@@ -66,7 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    inherit (finalAttrs) src;
     updateScript = writeScript "${finalAttrs.pname}-${finalAttrs.version}-updateScript" ''
       nix-shell '<nixpkgs>' -A ${finalAttrs.pname}${lib.optionalString enableUnstable "-unstable"}.passthru.update \
       > pkgs/os-specific/linux/firmware/ath9k/urls-and-hashes-${finalAttrs.version}.nix
