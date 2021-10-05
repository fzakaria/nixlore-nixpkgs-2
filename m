From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/79] nixos/containers-next: enable private users by default
Date: Tue, 05 Oct 2021 19:46:39 +0000
Message-ID: <140669.patch.bcb6671d569a@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/bcb6671d569a818b65bedf7c824e4aa5a9e9e385
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/containers-next.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
index fb4705dfc686..772f59343c0f 100644
--- a/nixos/modules/virtualisation/containers-next.nix
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -195,14 +195,18 @@ let
           Ephemeral = yesNo config.ephemeral;
           KillSignal = "SIGRTMIN+3";
           X-ActivationStrategy = config.activation.strategy;
+          PrivateUsers = mkDefault "yes";
         }
         (mkIf (!config.ephemeral) {
           LinkJournal = mkDefault "guest";
         })
       ];
-      filesConfig = mkIf config.sharedNix {
-        BindReadOnly = [ "/nix/store" "/nix/var/nix/db" "/nix/var/nix/daemon-socket" ];
-      };
+      filesConfig = mkMerge [
+        { PrivateUsersChown = mkDefault "yes"; }
+        (mkIf config.sharedNix {
+          BindReadOnly = [ "/nix/store" "/nix/var/nix/db" "/nix/var/nix/daemon-socket" ];
+        })
+      ];
       networkConfig = mkMerge [
         (mkIf (config.zone != null || config.network != null) {
           Private = true;
