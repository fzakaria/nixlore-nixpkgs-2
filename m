From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audit: Remove usage of stdenv.lib
Date: Sun, 31 Jan 2021 14:11:25 +0000
Message-ID: <111472.patch.6dfb84d462d5@nixpkgs.nixlore.dev>
In-Reply-To: <111472@nixpkgs.nixlore.dev>
References: <111472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111472/commits/6dfb84d462d599d42cf4b94249498755395585a3
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/audit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
index 0adc5f7aeb2b..84bc6086d122 100644
--- a/pkgs/os-specific/linux/audit/default.nix
+++ b/pkgs/os-specific/linux/audit/default.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
   # --whole-archive linker flag is required to be sure that linker
   # correctly chooses strong version of symbol regardless of order of
   # object files at command line.
-  + stdenv.lib.optionalString stdenv.targetPlatform.isStatic ''
+  + lib.optionalString stdenv.targetPlatform.isStatic ''
     export LDFLAGS=-Wl,--whole-archive
   '';
   meta = {
