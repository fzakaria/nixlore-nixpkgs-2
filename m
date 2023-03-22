From: "Martin Puppe" <dev@mpuppe.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/yggdrasil: fix configFile option
Date: Wed, 22 Mar 2023 19:19:10 +0000
Message-ID: <222595.patch.59c6fa02d656@nixpkgs.nixlore.dev>
In-Reply-To: <222595@nixpkgs.nixlore.dev>
References: <222595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222595/commits/59c6fa02d656e23328e62a370e5626b28c9029e0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell the configFile option cannot have worked as
intended. The Yggdrasil systemd service uses a dynamic user. As it was,
there was no way to set the correct permissions on a config file
beforehand which would allow the dynamic user to read the config file
without making it readable for all users. But since the config file can
contain a private key it *must not* be world-readable.

The file must only be readable by root. The file has to be copied and
the permissions have to be fixed during service startup. This can either
be done in a ExecStartPre directive with the '+' prefix (which executes
that command with elevated privileges), or it can be done more
declarative with the LoadCredential directive. I have chosen the latter
approach because it delegates more work to systemd itself. It should be
noted that this has the minor tradeoff that the config file must not be
larger than 1 MB. This is a limit which systemd imposes on credential
files. But I think 1 MB ought to be enough for anybody ;).

(cherry picked from commit 78ac8123569ae95e5967137d7fb97049b03ad69c)
---
 .../modules/services/networking/yggdrasil.nix | 40 ++++++++++++++-----
 1 file changed, 31 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
index 8ee991987284..ba588812fe33 100644
--- a/nixos/modules/services/networking/yggdrasil.nix
+++ b/nixos/modules/services/networking/yggdrasil.nix
@@ -64,6 +64,11 @@ in
         description = lib.mdDoc ''
           A file which contains JSON configuration for yggdrasil.
           See the {option}`settings` option for more information.
+
+          Note: This file must not be larger than 1 MB because it is passed to
+          the yggdrasil process via systemd‘s LoadCredential mechanism. For
+          details, see <https://systemd.io/CREDENTIALS/> and `man 5
+          systemd.exec`.
         '';
       };
 
@@ -145,21 +150,38 @@ in
         before = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
 
-        preStart =
-          (if settingsProvided || configFileProvided || cfg.persistentKeys then
+        # This script first prepares the config file, then it starts Yggdrasil.
+        # The preparation could also be done in ExecStartPre/preStart but only
+        # systemd versions >= v252 support reading credentials in ExecStartPre. As
+        # of February 2023, systemd v252 is not yet in the stable branch of NixOS.
+        #
+        # This could be changed in the future once systemd version v252 has
+        # reached NixOS but it does not have to be. Config file preparation is
+        # fast enough, it does not need elevated privileges, and `set -euo
+        # pipefail` should make sure that the service is not started if the
+        # preparation fails. Therefore, it is not necessary to move the
+        # preparation to ExecStartPre.
+        script = ''
+          set -euo pipefail
+
+          # prepare config file
+          ${(if settingsProvided || configFileProvided || cfg.persistentKeys then
             "echo "
 
             + (lib.optionalString settingsProvided
               "'${builtins.toJSON cfg.settings}'")
-            + (lib.optionalString configFileProvided "$(cat ${cfg.configFile})")
+            + (lib.optionalString configFileProvided
+              "$(cat \"$CREDENTIALS_DIRECTORY/yggdrasil.conf\")")
             + (lib.optionalString cfg.persistentKeys "$(cat ${keysPath})")
             + " | ${pkgs.jq}/bin/jq -s add | ${binYggdrasil} -normaliseconf -useconf"
           else
-            "${binYggdrasil} -genconf") + " > /run/yggdrasil/yggdrasil.conf";
+            "${binYggdrasil} -genconf") + " > /run/yggdrasil/yggdrasil.conf"}
+
+          # start yggdrasil
+          ${binYggdrasil} -useconffile /run/yggdrasil/yggdrasil.conf
+        '';
 
         serviceConfig = {
-          ExecStart =
-            "${binYggdrasil} -useconffile /run/yggdrasil/yggdrasil.conf";
           ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
           Restart = "always";
 
@@ -167,9 +189,9 @@ in
           StateDirectory = "yggdrasil";
           RuntimeDirectory = "yggdrasil";
           RuntimeDirectoryMode = "0750";
-          BindReadOnlyPaths = lib.optional configFileProvided cfg.configFile
-            ++ lib.optional cfg.persistentKeys keysPath;
-          ReadWritePaths = "/run/yggdrasil";
+          BindReadOnlyPaths = lib.optional cfg.persistentKeys keysPath;
+          LoadCredential =
+            mkIf configFileProvided "yggdrasil.conf:${cfg.configFile}";
 
           AmbientCapabilities = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
           CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_BIND_SERVICE";
