From: "Jens Nolte" <git@queezle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/greetd: Add default for restart-option
Date: Fri, 02 Apr 2021 02:54:26 +0000
Message-ID: <118294.patch.5a17f82ff5f1@nixpkgs.nixlore.dev>
In-Reply-To: <118294@nixpkgs.nixlore.dev>
References: <118294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118294/commits/5a17f82ff5f18a3e5ca90d469eb419d558af4818
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/greetd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index b1e29859ae19..c3072bf09964 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -42,7 +42,8 @@ in
 
     restart = mkOption {
       type = types.bool;
-      default = true;
+      default = !(cfg.settings ? initial_session);
+      defaultText = "!(config.services.greetd.settings ? initial_session)";
       description = ''
         Wether to restart greetd when it terminates (e.g. on failure).
         This is usually desirable so a user can always log in, but should be disabled when using 'settings.initial_session' (autologin),
