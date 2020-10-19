From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] nixos/apparmor: fix logprof.conf generation
Date: Mon, 19 Oct 2020 13:19:09 +0000
Message-ID: <101071.patch.27032f4dd602@nixpkgs.nixlore.dev>
In-Reply-To: <101071@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071/commits/27032f4dd6027abf103cabea60180e0205bb2d12
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/apparmor.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
index f5d5e4a9fd11..ad0cf2fbd7e5 100644
--- a/nixos/modules/security/apparmor.nix
+++ b/nixos/modules/security/apparmor.nix
@@ -142,7 +142,7 @@ in
       passAsFile = [ "header" ];
     } ''
       cp $headerPath $out
-      sed -n '/\\[qualifiers\\]/,''${n;p}' $footer > $out
+      sed '1,/\[qualifiers\]/d' $footer >> $out
     '';
 
     boot.kernelParams = [ "apparmor=1" "security=apparmor" ];
