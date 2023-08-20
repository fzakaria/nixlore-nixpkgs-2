From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] nixos/modules: timetagger: Use DynamicUser instead of setting user/group
Date: Sun, 20 Aug 2023 13:39:19 +0000
Message-ID: <250356.patch.39c077afe105@nixpkgs.nixlore.dev>
In-Reply-To: <250356@nixpkgs.nixlore.dev>
References: <250356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250356/commits/39c077afe105feb51911840d8986a4da7fb31b7a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/services/web-apps/timetagger.nix | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/nixos/modules/services/web-apps/timetagger.nix b/nixos/modules/services/web-apps/timetagger.nix
index 6b59cf187934..03772b68de1c 100644
--- a/nixos/modules/services/web-apps/timetagger.nix
+++ b/nixos/modules/services/web-apps/timetagger.nix
@@ -11,18 +11,6 @@ in {
         default = ["timetagger"];
       };
 
-      user = mkOption {
-        type = types.nonEmptyStr;
-        default = "timetagger";
-        description = mdDoc "User account under which timetagger runs.";
-      };
-
-      group = mkOption {
-        type = types.nonEmptyStr;
-        default = "timetagger";
-        description = mdDoc "Group account under which timetagger runs.";
-      };
-
       address = mkOption {
         type = ipAddress;
         default = "127.0.0.1";
@@ -59,8 +47,7 @@ in {
       ];
       serviceConfig = {
         Type = "simple";
-        User = cfg.user;
-        Group = cfg.group;
+        DynamicUser = true;
         RuntimeDirectory = "timetagger";
         CacheDirectory = "timetagger";
         RuntimeDirectoryPreserve = true;
