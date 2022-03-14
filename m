From: "Pascal VITOUX" <pascal@ordissimo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/graylog: fix group creation
Date: Mon, 14 Mar 2022 09:56:27 +0000
Message-ID: <164091.patch.045b81995920@nixpkgs.nixlore.dev>
In-Reply-To: <164091@nixpkgs.nixlore.dev>
References: <164091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164091/commits/045b819959208f55e85a5f58b2dd082eff4cfbfa
X-GitHub-Login: Pascal-Vtx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described in #163571, the graylog group was not created by the
module.
---
 nixos/modules/services/logging/graylog.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/logging/graylog.nix b/nixos/modules/services/logging/graylog.nix
index e6a23233ba28..28e2d18bf031 100644
--- a/nixos/modules/services/logging/graylog.nix
+++ b/nixos/modules/services/logging/graylog.nix
@@ -132,7 +132,7 @@ in
         description = "Graylog server daemon user";
       };
     };
-    users.groups = mkIf (cfg.user == "graylog") {};
+    users.groups = mkIf (cfg.user == "graylog") { graylog = {}; };
 
     systemd.tmpfiles.rules = [
       "d '${cfg.messageJournalDir}' - ${cfg.user} - - -"
