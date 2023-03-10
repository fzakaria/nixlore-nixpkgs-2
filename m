From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 10 Mar 2023 08:36:18 +0000
Message-ID: <219942.c1463454791@nixpkgs.nixlore.dev>
In-Reply-To: <219942@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#issuecomment-1463454791
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### editorconfig:
`nix run nixpkgs#nixpkgs-fmt nixos/tests/druid/with_hdfs.nix`

### nixos manual:
All options need to be updated to markdown. For example,
```diff
diff --git a/nixos/modules/services/cluster/druid/default.nix b/nixos/modules/services/cluster/druid/default.nix
index 62c100ad8a4..a756c6edd07 100644
--- a/nixos/modules/services/cluster/druid/default.nix
+++ b/nixos/modules/services/cluster/druid/default.nix
@@ -4,10 +4,10 @@ let
   cfg = config.services.druid;

   druidServiceOption = serviceName: {
-    enable = mkEnableOption serviceName;
+    enable = mkEnableOption (mdDoc serviceName);
     restartIfChanged = mkOption {
       type = types.bool;
-      description = ''
+      description = mdDoc ''
         Automatically restart the service on config change.
         This can be set to false to defer restarts on clusters running critical applications.
         Please consider the security implications of inadvertently running an older version,
@@ -18,26 +18,26 @@ let
     config = mkOption {
       default = { };
       type = types.attrsOf types.anything;
-      description = "(key=value) Configuration to be written to runtime.properties of the druid ${serviceName}";
+      description = mdDoc "(key=value) Configuration to be written to runtime.properties of the druid ${serviceName}";
     };
-    jdk = mkPackageOption pkgs "JDK" {
+    jdk = mkPackageOptionMD pkgs "JDK" {
       default = [ "jdk8_headless" ];
     };
```

### restricted eval:
replace `fetchTarball` with `fetchurl`

I have a few more suggestions, but can you push these changes to see if CI passes first?
