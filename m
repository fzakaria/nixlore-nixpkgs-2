From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cron: recommend systemd timers
Date: Sun, 14 Aug 2022 15:09:04 +0000
Message-ID: <186675.patch.a3f213dce4a8@nixpkgs.nixlore.dev>
In-Reply-To: <186675@nixpkgs.nixlore.dev>
References: <186675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186675/commits/a3f213dce4a8dcde57afd0ff2fa9eb5bb88f02bc
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently, I asked a question about cron on the NixOS Discourse [1] and
was told that it’s probably better to use systemd timers. If that is the
consensus of the NixOS community, then the documentation should say so.

[1]: <https://discourse.nixos.org/t/cron-what-are-the-requirements-for-setuiding-sendmail/20715>
---
 nixos/modules/services/scheduling/cron.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/scheduling/cron.nix b/nixos/modules/services/scheduling/cron.nix
index 6e8fe5d9d031..4b3d5a516eda 100644
--- a/nixos/modules/services/scheduling/cron.nix
+++ b/nixos/modules/services/scheduling/cron.nix
@@ -40,7 +40,13 @@ in
       enable = mkOption {
         type = types.bool;
         default = false;
-        description = lib.mdDoc "Whether to enable the Vixie cron daemon.";
+        description = lib.mdDoc ''
+          Whether to enable the Vixie cron daemon.
+
+          In general, you’ll probably have a better experience if you use systemd
+          timers instead of cron jobs. See {option}`systemd.timers` and
+          {option}`systemd.user.services.<name>.startAt`.
+        '';
       };
 
       mailto = mkOption {
