From: "Andrei Pampu" <pampu.s.andrei@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ombi: set ombi as system user
Date: Sun, 25 Apr 2021 20:08:59 +0000
Message-ID: <120637.patch.e88bf5f13b0e@nixpkgs.nixlore.dev>
In-Reply-To: <120637@nixpkgs.nixlore.dev>
References: <120637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120637/commits/e88bf5f13b0eb099a66a3aa5a95f1e13eb1a10c4
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ombi.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/ombi.nix b/nixos/modules/services/misc/ombi.nix
index 83f433e0be4a..b5882168e519 100644
--- a/nixos/modules/services/misc/ombi.nix
+++ b/nixos/modules/services/misc/ombi.nix
@@ -70,6 +70,7 @@ in {
 
     users.users = mkIf (cfg.user == "ombi") {
       ombi = {
+        isSystemUser = true;
         group = cfg.group;
         home = cfg.dataDir;
       };
