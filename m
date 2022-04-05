From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mailman: ensure Postfix is started after Mailman
Date: Tue, 05 Apr 2022 10:26:06 +0000
Message-ID: <167324.patch.572131c6a945@nixpkgs.nixlore.dev>
In-Reply-To: <167324@nixpkgs.nixlore.dev>
References: <167324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167324/commits/572131c6a945069dba5a12a0354df8254224a458
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On first run, Postfix will refuse to start if it's started before
Mailman is up, because it'll try to read the map files generated
Mailman the first time it's started, and they won't exist yet.  To fix
this, make sure Postfix isn't started until after Mailman is up if
they're both activated at the same time.
---
 nixos/modules/services/mail/mailman.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index f36abadf9d77..eee413df56da 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -313,6 +313,7 @@ in {
     systemd.services = {
       mailman = {
         description = "GNU Mailman Master Process";
+        before = lib.optional cfg.enablePostfix "postfix.service";
         after = [ "network.target" ]
           ++ lib.optional cfg.enablePostfix "postfix-setup.service";
         restartTriggers = [ config.environment.etc."mailman.cfg".source ];
