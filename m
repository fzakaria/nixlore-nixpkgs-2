From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dendrite: use umask and chmod to protect configuration
Date: Tue, 04 May 2021 19:21:53 +0000
Message-ID: <121728.patch.43c2ef2079c6@nixpkgs.nixlore.dev>
In-Reply-To: <121728@nixpkgs.nixlore.dev>
References: <121728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121728/commits/43c2ef2079c61f5b007350c4f8b6ad28082c5f67
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, we can use envsubst even if no environmentFile is defined.
---
 nixos/modules/services/misc/matrix-dendrite.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
index b719df29c5ab..2710c96f3171 100644
--- a/nixos/modules/services/misc/matrix-dendrite.nix
+++ b/nixos/modules/services/misc/matrix-dendrite.nix
@@ -154,14 +154,13 @@ in
         RuntimeDirectory = "matrix-dendrite";
         RuntimeDirectoryMode = "0700";
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
-        ExecStartPre =
-          if (cfg.environmentFile != null) then ''
-            ${pkgs.envsubst}/bin/envsubst \
-              -i ${configurationYaml} \
-              -o /run/matrix-dendrite/dendrite.yaml
-          '' else ''
-            ${pkgs.coreutils}/bin/cp ${configurationYaml} /run/matrix-dendrite/dendrite.yaml
-          '';
+        ExecStartPre = lib.singleton ''
+          ${pkgs.envsubst}/bin/envsubst -no-unset -no-empty \
+            -i ${configurationYaml} \
+            -o /run/matrix-dendrite/dendrite.yaml
+        '' ++ [
+          "${pkgs.coreutils}/bin/chmod a-w /run/matrix-dendrite/dendrite.yaml"
+        ];
         ExecStart = lib.strings.concatStringsSep " " ([
           "${pkgs.matrix-dendrite}/bin/dendrite-monolith-server"
           "--config /run/matrix-dendrite/dendrite.yaml"
@@ -174,6 +173,7 @@ in
         ]);
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         Restart = "on-failure";
+        Umask = "0027";
       };
     };
   };
