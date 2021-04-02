From: "Jens Nolte" <git@queezle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/greetd: Configure 'greeter'-user
Date: Fri, 02 Apr 2021 02:54:25 +0000
Message-ID: <118294.patch.bff0166fb216@nixpkgs.nixlore.dev>
In-Reply-To: <118294@nixpkgs.nixlore.dev>
References: <118294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118294/commits/bff0166fb2166e3e2a4ee05173a200a04480a397
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/greetd.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/display-managers/greetd.nix b/nixos/modules/services/display-managers/greetd.nix
index ab2990ab664f..b1e29859ae19 100644
--- a/nixos/modules/services/display-managers/greetd.nix
+++ b/nixos/modules/services/display-managers/greetd.nix
@@ -23,8 +23,6 @@ in
         {
           default_session = {
             command = "''${pkgs.greetd.greetd}/bin/agreety --cmd sway";
-            # you have to create the 'greeter'-user
-            user = "greeter";
           };
         }
       '';
@@ -55,6 +53,7 @@ in
   config = mkIf cfg.enable {
 
     services.greetd.settings.terminal.vt = mkDefault cfg.vt;
+    services.greetd.settings.default_session = mkDefault "greeter";
 
     security.pam.services.greetd = {
       allowNullPassword = true;
@@ -98,6 +97,8 @@ in
     };
 
     systemd.defaultUnit = "graphical.target";
+
+    users.users.greeter.isSystemUser = true;
   };
 
   meta.maintainers = with maintainers; [ queezle ];
