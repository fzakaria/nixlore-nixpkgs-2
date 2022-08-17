From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/epgstation: add a new option 'ffmpeg'
Date: Wed, 17 Aug 2022 13:24:28 +0000
Message-ID: <187120.patch.8d4811ee6083@nixpkgs.nixlore.dev>
In-Reply-To: <187120@nixpkgs.nixlore.dev>
References: <187120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187120/commits/8d4811ee6083fc9b45f999289f4d8c5bb8ecb9d0
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/epgstation/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
index 191f6eb52e57..e2d65e900fb1 100644
--- a/nixos/modules/services/video/epgstation/default.nix
+++ b/nixos/modules/services/video/epgstation/default.nix
@@ -87,6 +87,13 @@ in
       description = "epgstation package to use";
     };
 
+    ffmpeg = lib.mkOption {
+      default = pkgs.ffmpeg-full;
+      type = lib.types.package;
+      defaultText = lib.literalExpression "pkgs.ffmpeg-full";
+      description = "ffmpeg package to use for encoding";
+    };
+
     usePreconfiguredStreaming = lib.mkOption {
       type = lib.types.bool;
       default = true;
@@ -277,6 +284,8 @@ in
       package = lib.mkDefault pkgs.mariadb;
       ensureDatabases = [ cfg.database.name ];
       # FIXME: enable once mysqljs supports auth_socket
+      # https://github.com/mysqljs/mysql/issues/1507
+      #
       # ensureUsers = [ {
       #   name = username;
       #   ensurePermissions = { "${cfg.database.name}.*" = "ALL PRIVILEGES"; };
@@ -294,8 +303,8 @@ in
             database = cfg.database.name;
           };
 
-          ffmpeg = lib.mkDefault "${pkgs.ffmpeg-full}/bin/ffmpeg";
-          ffprobe = lib.mkDefault "${pkgs.ffmpeg-full}/bin/ffprobe";
+          ffmpeg = lib.mkDefault "${cfg.ffmpeg}/bin/ffmpeg";
+          ffprobe = lib.mkDefault "${cfg.ffmpeg}/bin/ffprobe";
 
           # for disambiguation with TypeScript files
           recordedFileExtension = lib.mkDefault ".m2ts";
