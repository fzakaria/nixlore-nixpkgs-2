From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] nixos/sourcehut: fix git service
Date: Wed, 23 Nov 2022 23:02:16 +0000
Message-ID: <202608.patch.1a5e7e1bca8b@nixpkgs.nixlore.dev>
In-Reply-To: <202608@nixpkgs.nixlore.dev>
References: <202608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202608/commits/1a5e7e1bca8bda32da28107e5a2c68ce0e8c607c
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #201425.
---
 nixos/modules/services/misc/sourcehut/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
index 9e1660e2f9bb..4ec3b0052771 100644
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ b/nixos/modules/services/misc/sourcehut/default.nix
@@ -826,7 +826,6 @@ in
         '';
       };
       systemd.services.sshd = {
-        #path = optional cfg.git.enable [ cfg.git.package ];
         serviceConfig = {
           BindReadOnlyPaths =
             # Note that those /usr/bin/* paths are hardcoded in multiple places in *.sr.ht,
@@ -859,14 +858,12 @@ in
                 set -e
                 cd /run/sourcehut/gitsrht/subdir
                 set -x
+                export SRHT_CONFIG=/run/sourcehut/gitsrht/config.ini
                 exec -a "$0" ${pkgs.sourcehut.gitsrht}/bin/gitsrht-shell "$@"
               ''}:/usr/bin/gitsrht-shell"
               "${pkgs.writeShellScript "gitsrht-update-hook" ''
                 set -e
-                test -e "''${PWD%/*}"/config.ini ||
-                # Git hooks are run relative to their repository's directory,
-                # but gitsrht-update-hook looks up ../config.ini
-                ln -s /run/sourcehut/gitsrht/config.ini "''${PWD%/*}"/config.ini
+                export SRHT_CONFIG=/run/sourcehut/gitsrht/config.ini
                 # hooks/post-update calls /usr/bin/gitsrht-update-hook as hooks/stage-3
                 # but this wrapper being a bash script, it overrides $0 with /usr/bin/gitsrht-update-hook
                 # hence this hack to put hooks/stage-3 back into gitsrht-update-hook's $0
@@ -1056,6 +1053,10 @@ in
               mkDefault "${cfg.git.user}:${cfg.git.group}";
           };
           systemd.services.sshd = baseService;
+          systemd.tmpfiles.rules =
+            [ "D ${cfg.settings."git.sr.ht".repos} 700 ${cfg.git.user} ${cfg.git.group} - - "
+              "L+ /var/log/gitsrht-shell - - - - /dev/null"
+            ];
         }
         (mkIf cfg.nginx.enable {
           services.nginx.virtualHosts."git.${domain}" = {
