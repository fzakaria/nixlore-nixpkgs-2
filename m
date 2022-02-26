From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/opentracker: escape paths for systemd
Date: Sat, 26 Feb 2022 18:13:16 +0000
Message-ID: <162013.patch.24943bb3d6b0@nixpkgs.nixlore.dev>
In-Reply-To: <162013@nixpkgs.nixlore.dev>
References: <162013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162013/commits/24943bb3d6b0113a65a9612f0ebb68188c10c4bb
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/opentracker.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/torrent/opentracker.nix b/nixos/modules/services/torrent/opentracker.nix
index 38e5564c91c0..95896bd82911 100644
--- a/nixos/modules/services/torrent/opentracker.nix
+++ b/nixos/modules/services/torrent/opentracker.nix
@@ -8,9 +8,10 @@ let
     if cfg."${attr}File" != null then
       cfg."${attr}File"
     else if cfg.${attr} != null then
-      pkgs.writeText
-        "opentracker-${attr}.txt"
-        (concatMapStrings (hash: "${hash}\n") cfg.${attr})
+      toString
+        (pkgs.writeText
+          "opentracker-${attr}.txt"
+          (concatMapStrings (hash: "${hash}\n") cfg.${attr}))
     else
       null;
 
@@ -23,6 +24,8 @@ let
     restrictStats = cfg.restrictStats.enable;
   };
 
+  escapeColon = replaceStrings [ ":" "\\" ] [ "\\:" "\\\\" ];
+
   mkService = { description, RestrictAddressFamilies, pkg, configFile }: {
     inherit description;
     after = [ "network.target" ];
@@ -52,8 +55,8 @@ let
       MemoryDenyWriteExecute = true;
       RestrictRealtime = true;
       RestrictSUIDSGID = true;
-      BindReadOnlyPaths = optional (blacklistFile != null) "${blacklistFile}:/run/opentracker/blacklist.txt"
-                       ++ optional (whitelistFile != null) "${whitelistFile}:/run/opentracker/whitelist.txt";
+      BindReadOnlyPaths = optional (blacklistFile != null) "${escapeColon blacklistFile}:/run/opentracker/blacklist.txt"
+                       ++ optional (whitelistFile != null) "${escapeColon whitelistFile}:/run/opentracker/whitelist.txt";
     };
   };
 
