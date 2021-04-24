From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 24 Apr 2021 17:33:31 +0000
Message-ID: <113244.c826126654@nixpkgs.nixlore.dev>
In-Reply-To: <113244@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#issuecomment-826126654
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
index 3a7720be0eb..2073f2a491f 100644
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
index e0c4f635180..965794c519e 100644
--- a/nixos/modules/services/misc/sourcehut/git.nix
+++ b/nixos/modules/services/misc/sourcehut/git.nix
@@ -181,12 +181,9 @@ in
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

     services.nginx.virtualHosts = with builtins; let
```

We should only register the builds.sr.ht dispatcher if the service is actually enabled. Otherwise none of the authentication hooks will work.
