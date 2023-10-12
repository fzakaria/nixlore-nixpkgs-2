From: "Zzy Wysm" <zzy@zzywysm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: enable more hardening options
Date: Thu, 12 Oct 2023 19:29:57 +0000
Message-ID: <260751.patch.763447ec6ec4@nixpkgs.nixlore.dev>
In-Reply-To: <260751@nixpkgs.nixlore.dev>
References: <260751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260751/commits/763447ec6ec40148b858c49a29e2a1c1cf3591b5
X-GitHub-Login: zzywysm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openssh only enables position-independent executables at the moment.  Given its privileged access and attack surface, it should have more binary hardening options enabled.
---
 pkgs/tools/networking/openssh/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 7d01deb36020..812022704ac1 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  hardeningEnable = [ "pie" ];
+  hardeningEnable = [ "fortify" "stackprotector" "pie" "relro" "bindnow" ];
 
   doCheck = true;
   enableParallelChecking = false;
