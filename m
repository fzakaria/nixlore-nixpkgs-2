From: "Thomas Bereknyei" <tomberek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] nixos/sourcehut: malte-v patch
Date: Tue, 16 Feb 2021 00:38:35 +0000
Message-ID: <113244.patch.d5922728ed1e@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244/commits/d5922728ed1ea02de741313425a09a006f796506
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/sourcehut/builds.nix | 2 ++
 nixos/modules/services/misc/sourcehut/git.nix    | 5 +----
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
index 372ee4d7a5d4..39607d44077a 100644
--- a/nixos/modules/services/misc/sourcehut/builds.nix
+++ b/nixos/modules/services/misc/sourcehut/builds.nix
@@ -190,6 +190,8 @@ in
       "builds.sr.ht".redis = mkDefault "redis://${rcfg.bind}:${toString rcfg.port}/3";
       # The shell used for ssh
       "builds.sr.ht".shell = mkDefault "runner-shell";
+      # Register the builds.sr.ht dispatcher
+      "git.sr.ht::dispatch".${builtins.unsafeDiscardStringContext "${pkgs.sourcehut.buildsrht}/bin/buildsrht-keys"} = mkDefault "${user}:${user}";
 
       # Location for build logs, images, and control command
     } // lib.attrsets.optionalAttrs scfg.enableWorker {
diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
index d5a03f464dc7..05802ef6aa6e 100644
--- a/nixos/modules/services/misc/sourcehut/git.nix
+++ b/nixos/modules/services/misc/sourcehut/git.nix
@@ -179,12 +179,9 @@ in
       # value. When someone tries to log in as this user, this program is executed
       # and is expected to omit an AuthorizedKeys file.
       #
-      # Discard of the string context is in order to allow derivation-dervied strings.
+      # Discard of the string context is in order to allow derivation-derived strings.
       # This is safe if the relevant package is installed which will be the case if the setting is utilized.
-      #
-      # Uncomment the relevant lines to enable the various sr.ht dispatchers.
       "git.sr.ht::dispatch".${builtins.unsafeDiscardStringContext "${pkgs.sourcehut.gitsrht}/bin/gitsrht-keys"} = mkDefault "${user}:${user}";
-      "git.sr.ht::dispatch".${builtins.unsafeDiscardStringContext "${pkgs.sourcehut.buildsrht}/bin/buildsrht-keys"} = mkDefault "buildsrht:buildsrht";
     };
 
     services.nginx.virtualHosts."git.${cfg.originBase}" = {
