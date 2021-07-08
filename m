From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Thu, 08 Jul 2021 11:55:54 +0000
Message-ID: <119110.c876376293@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-876376293
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 check thiss small update:
```diff
diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index a11c9238784..5b022285493 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -5,6 +5,15 @@ let

   settingsFormat = pkgs.formats.json {};
   configFile = settingsFormat.generate "production.json" cfg.settings;
+
+  env = {
+    NODE_CONFIG_DIR = "/var/lib/peertube/config";
+    NODE_ENV = "production";
+    NODE_EXTRA_CA_CERTS = "/etc/ssl/certs/ca-certificates.crt";
+    NPM_CONFIG_PREFIX = cfg.package;
+    HOME = cfg.package;
+  };
+
   systemCallsList = [ "@cpu-emulation" "@debug" "@keyring" "@ipc" "@memlock" "@mount" "@obsolete" "@privileged" "@setuid" ];

   cfgService = {
@@ -39,6 +48,19 @@ let
     SystemCallArchitectures = "native";
   };

+  envFile = pkgs.writeText "peertube.env" (lib.concatMapStrings (s: s + "\n") (
+    (lib.concatLists (lib.mapAttrsToList (name: value:
+      if value != null then [
+        "${name}=\"${toString value}\""
+      ] else []
+    ) env))));
+
+  peertubeEnv = pkgs.writeShellScriptBin "peertube-env" ''
+    set -a
+    source "${envFile}"
+    eval -- "\$@ --prefix $NPM_CONFIG_PREFIX"
+  '';
+
 in {
   options.services.peertube = {
     enable = lib.mkEnableOption "Enable Peertube’s service";
@@ -334,10 +356,7 @@ in {
         ++ lib.optionals cfg.database.createLocally [ "postgresql.service" "peertube-init-db.service" ];
       wantedBy = [ "multi-user.target" ];

-      environment.NODE_CONFIG_DIR = "/var/lib/peertube/config";
-      environment.NODE_ENV = "production";
-      environment.NODE_EXTRA_CA_CERTS = "/etc/ssl/certs/ca-certificates.crt";
-      environment.HOME = cfg.package;
+      environment = env;

       path = with pkgs; [ bashInteractive ffmpeg nodejs-14_x openssl yarn youtube-dl ];

@@ -413,6 +432,7 @@ in {
           group = cfg.group;
         };
       })
+      (lib.attrsets.setAttrByPath [ cfg.user "packages" ] [ cfg.package peertubeEnv pkgs.ffmpeg pkgs.nodejs-14_x ])
       (lib.mkIf cfg.redis.enableUnixSocket {${config.services.peertube.user}.extraGroups = [ "redis" ];})
     ];

```

This patch allowed work CLI tools. Example:
```
sudo su - peertube -s /bin/sh -c "peertube-env npm run optimize-old-videos"
```

Command:
```
sudo su - peertube -s /bin/sh -c "peertube-env npm run create-transcoding-job -- --generate-hls -v [videoUUID]"
```
Not working:
```
npm ERR! code ENOENT
npm ERR! syscall open
npm ERR! path /var/empty/package.json
npm ERR! errno -2
npm ERR! enoent ENOENT: no such file or directory, open '/var/empty/package.json'
npm ERR! enoent This is related to npm not being able to find a file.
npm ERR! enoent
```
Is there a way to fix it?
