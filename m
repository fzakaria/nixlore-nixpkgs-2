From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/aesmd: remove syslog.target
Date: Tue, 11 Jan 2022 18:51:10 +0000
Message-ID: <154633.patch.c74e40fb3e1e@nixpkgs.nixlore.dev>
In-Reply-To: <154633@nixpkgs.nixlore.dev>
References: <154633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154633/commits/c74e40fb3e1efca3932bd4cbe6ea472764b6e1f2
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/aesmd.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
index 8b3f010d7c4d..8c474a3fcb1f 100644
--- a/nixos/modules/services/security/aesmd.nix
+++ b/nixos/modules/services/security/aesmd.nix
@@ -104,11 +104,7 @@ in
         description = "Intel Architectural Enclave Service Manager";
         wantedBy = [ "multi-user.target" ];
 
-        after = [
-          "auditd.service"
-          "network.target"
-          "syslog.target"
-        ];
+        after = [ "auditd.service" "network.target" ];
 
         environment = {
           NAME = "aesm_service";
