From: "Antoine Martin" <antoine@alarsyo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/paperless-ng: fix mail importer
Date: Fri, 25 Mar 2022 17:31:36 +0000
Message-ID: <165772.patch.16f80139f083@nixpkgs.nixlore.dev>
In-Reply-To: <165772@nixpkgs.nixlore.dev>
References: <165772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165772/commits/16f80139f08397a41e6981dccf9f8ae5ff13d1a2
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The private network setting was placed on the wrong service
---
 nixos/modules/services/misc/paperless-ng.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
index 11e44f5ece57..881fa93c04ee 100644
--- a/nixos/modules/services/misc/paperless-ng.nix
+++ b/nixos/modules/services/misc/paperless-ng.nix
@@ -216,6 +216,8 @@ in
         Restart = "on-failure";
         # The `mbind` syscall is needed for running the classifier.
         SystemCallFilter = defaultServiceConfig.SystemCallFilter ++ [ "mbind" ];
+        # Needs to talk to mail server for automated import rules
+        PrivateNetwork = false;
       };
       environment = env;
       wantedBy = [ "multi-user.target" ];
@@ -258,8 +260,6 @@ in
             '${cfg.passwordFile}' '${cfg.dataDir}/superuser-password'
         '';
         Type = "oneshot";
-        # Needs to talk to mail server for automated import rules
-        PrivateNetwork = false;
       };
     };
 
