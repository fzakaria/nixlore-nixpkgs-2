From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yt test
Date: Sat, 01 Jul 2023 18:34:05 +0000
Message-ID: <240961.patch.bd2171f398c6@nixpkgs.nixlore.dev>
In-Reply-To: <240961@nixpkgs.nixlore.dev>
References: <240961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240961/commits/bd2171f398c6d6f7fd97a892eab1fdcf697fde6c
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/youtrack.nix | 159 +++++++++++--------
 pkgs/servers/jetbrains/youtrack/default.nix  |  87 ++++++++++
 pkgs/top-level/all-packages.nix              |   3 +-
 3 files changed, 185 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/servers/jetbrains/youtrack/default.nix

diff --git a/nixos/modules/services/web-apps/youtrack.nix b/nixos/modules/services/web-apps/youtrack.nix
index 09a2b9e965c0..ca79082ecc81 100644
--- a/nixos/modules/services/web-apps/youtrack.nix
+++ b/nixos/modules/services/web-apps/youtrack.nix
@@ -5,20 +5,13 @@ with lib;
 let
   cfg = config.services.youtrack;
 
-  extraAttr = concatStringsSep " " (mapAttrsToList (k: v: "-D${k}=${v}") (stdParams // cfg.extraParams));
-  mergeAttrList = lib.foldl' lib.mergeAttrs {};
-
-  stdParams = mergeAttrList [
-    (optionalAttrs (cfg.baseUrl != null) {
-      "jetbrains.youtrack.baseUrl" = cfg.baseUrl;
-    })
-    {
-    "java.aws.headless" = "true";
-    "jetbrains.youtrack.disableBrowser" = "true";
-    }
-  ];
+  statePath = "${cfg.statePath}/${cfg.package.baseVersion}";
 in
 {
+  imports = [
+    (mkRenamedOptionModule [ "services" "youtrack" "baseUrl" ] [ "services" "youtrack" "settings" "base-url" ])
+  ];
+
   options.services.youtrack = {
 
     enable = mkEnableOption (lib.mdDoc "YouTrack service");
@@ -31,36 +24,12 @@ in
       type = types.str;
     };
 
-    baseUrl = mkOption {
-      description = lib.mdDoc ''
-        Base URL for youtrack. Will be auto-detected and stored in database.
-      '';
-      type = types.nullOr types.str;
-      default = null;
-    };
-
-    extraParams = mkOption {
-      default = {};
-      description = lib.mdDoc ''
-        Extra parameters to pass to youtrack. See
-        https://www.jetbrains.com/help/youtrack/standalone/YouTrack-Java-Start-Parameters.html
-        for more information.
-      '';
-      example = literalExpression ''
-        {
-          "jetbrains.youtrack.overrideRootPassword" = "tortuga";
-        }
-      '';
-      type = types.attrsOf types.str;
-    };
-
     package = mkOption {
       description = lib.mdDoc ''
         Package to use.
       '';
       type = types.package;
-      default = pkgs.youtrack;
-      defaultText = literalExpression "pkgs.youtrack";
+      relatedPackages = [ "youtrack_2022_3" "youtrack_2023_1" ];
     };
 
     port = mkOption {
@@ -73,7 +42,8 @@ in
 
     statePath = mkOption {
       description = lib.mdDoc ''
-        Where to keep the youtrack database.
+        Path were the YouTrack state is stored.
+        To this path the base version (e.g. 2023_1) of the used package will be appended.
       '';
       type = types.path;
       default = "/var/lib/youtrack";
@@ -95,7 +65,7 @@ in
         for more information.
       '';
       type = types.separatedString " ";
-      example = "-XX:MetaspaceSize=250m";
+      example = "--J-XX:MetaspaceSize=250m";
       default = "";
     };
 
@@ -114,34 +84,99 @@ in
       type = types.str;
       default = "350m";
     };
-  };
-
-  config = mkIf cfg.enable {
 
-    systemd.services.youtrack = {
-      environment.HOME = cfg.statePath;
-      environment.YOUTRACK_JVM_OPTS = "${extraAttr}";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      path = with pkgs; [ unixtools.hostname ];
-      serviceConfig = {
-        Type = "simple";
-        User = "youtrack";
-        Group = "youtrack";
-        Restart = "on-failure";
-        ExecStart = ''${cfg.package}/bin/youtrack --J-Xmx${cfg.maxMemory} --J-XX:MaxMetaspaceSize=${cfg.maxMetaspaceSize} ${cfg.jvmOpts} ${cfg.address}:${toString cfg.port}'';
+    settings = mkOption {
+      type = with types; attrsOf (oneOf [ bool int str ]);
+      description = lib.mdDoc ''
+        Settings directly set in a YouTrack configuration file.
+        See https://www.jetbrains.com/help/youtrack/server/2023.1/YouTrack-Java-Start-Parameters.html
+        for more information.
+      '';
+      example = {
+        tls-redirect-from-http = true;
       };
+      default = {};
     };
+  };
 
-    users.users.youtrack = {
-      description = "Youtrack service user";
-      isSystemUser = true;
-      home = cfg.statePath;
-      createHome = true;
-      group = "youtrack";
+  config = mkIf cfg.enable {
+    # XXX: Drop all version feature switches at the point when we consider YT 2022.3 as outdated.
+    services.youtrack.package = with pkgs;
+      mkDefault (
+        if versionOlder config.system.stateVersion "23.11" then youtrack_2022_3
+        else youtrack_2023_1
+      );
+
+    services.youtrack.settings = {
+      listen-address = cfg.address;
+      listen-port = toString cfg.port;
     };
 
-    users.groups.youtrack = {};
+    systemd.services.youtrack = let
+      service_2022_3 = let
+        extraAttr = concatStringsSep " " (mapAttrsToList (k: v: "-D${k}=${v}") (stdParams // cfg.extraParams));
+        mergeAttrList = lib.foldl' lib.mergeAttrs {};
+
+        stdParams = mergeAttrList [
+          (optionalAttrs (cfg.settings.base-url != null) {
+            "jetbrains.youtrack.baseUrl" = cfg.settings.base-url;
+          })
+          {
+          "java.aws.headless" = "true";
+          "jetbrains.youtrack.disableBrowser" = "true";
+          }
+        ];
+      in {
+        environment.HOME = cfg.statePath;
+        environment.YOUTRACK_JVM_OPTS = "${extraAttr}";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        path = with pkgs; [ unixtools.hostname ];
+        serviceConfig = {
+          Type = "simple";
+          DynamicUser = true;
+          User = "youtrack";
+          Group = "youtrack";
+          Restart = "on-failure";
+          ExecStart = ''${cfg.package}/bin/youtrack --J-Xmx${cfg.maxMemory} --J-XX:MaxMetaspaceSize=${cfg.maxMetaspaceSize} ${cfg.jvmOpts} ${cfg.address}:${toString cfg.port}'';
+        };
+      };
+      service_2023_1 = let 
+        package = cfg.package.override {
+          statePath = statePath;
+        };
+      in {
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        path = with pkgs; [ unixtools.hostname ];
+        preStart = ''
+          # This detects old (i.e. <= 2022.3) installations that were not migrated yet
+          # and migrates them to the new state directory style
+          if [[ -d ${cfg.statePath}/teamsysdata ]]
+          then
+            mkdir -p ${cfg.statePath}/2022_3
+            mv ${cfg.statePath}/.* ${cfg.statePath}/2022_3
+          fi
+        '' ++ optionalString (versionAtLeast cfg.package.version "2023.1") ''
+          ${package}/bin/youtrack configure -J-Ddisable.configuration.wizard.on.upgrade=true
+          ${package}/bin/youtrack configure --listen-port=${toString cfg.port} ${lib.concatStringsSep " " (mapAttrsToList (name: value: "--${name}=${toString value}") cfg.settings )}
+        '';
+        environment.HOME = statePath;
+        serviceConfig = lib.mkMerge [
+          {
+            Type = "simple";
+            DynamicUser = true;
+            User = "youtrack";
+            Group = "youtrack";
+            Restart = "on-failure";
+            ExecStart = ''${package}/bin/youtrack run --J-Xmx${cfg.maxMemory} --J-XX:MaxMetaspaceSize=${cfg.maxMetaspaceSize} ${cfg.jvmOpts}'';
+          }
+          (mkIf (cfg.statePath == "/var/lib/youtrack") {
+            StateDirectory = "youtrack youtrack/${cfg.package.baseVersion}";
+          })
+        ];
+      };
+    in if versionAtLeast cfg.package.version "2023.1" then service_2023_1 else service_2022_3;
 
     services.nginx = mkIf (cfg.virtualHost != null) {
       upstreams.youtrack.servers."${cfg.address}:${toString cfg.port}" = {};
@@ -173,9 +208,7 @@ in
             proxy_set_header X-Forwarded-Proto $scheme;
           '';
         };
-
       };
     };
-
   };
 }
diff --git a/pkgs/servers/jetbrains/youtrack/default.nix b/pkgs/servers/jetbrains/youtrack/default.nix
new file mode 100644
index 000000000000..488ebdf02e7f
--- /dev/null
+++ b/pkgs/servers/jetbrains/youtrack/default.nix
@@ -0,0 +1,87 @@
+{ lib, stdenv, fetchurl, fetchzip, makeWrapper, jdk17, p7zip, gawk}:
+let
+  meta = with lib; {
+    description = "Issue tracking and project management tool for developers";
+    maintainers = teams.serokell.members;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    # https://www.jetbrains.com/youtrack/buy/license.html
+    license = licenses.unfree;
+  };
+
+  generic = {
+    version, hash,
+    baseStatePath ? "/var/lib/youtrack"
+  }: stdenv.mkDerivation rec {
+    pname = "youtrack";
+    inherit version;
+
+    # This base version is seperated by _ instaed of . to ensure path compatability and confusion
+    baseVersion = with lib; pipe version [
+      versions.splitVersion
+      (take 2)
+      (concatStringsSep "_")
+    ];
+
+    src = fetchzip {
+      url = "https://download.jetbrains.com/charisma/youtrack-${version}.zip";
+      inherit hash;
+    };
+
+    nativeBuildInputs = [ makeWrapper p7zip ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/app
+      cp -a . $out/app
+
+      for path in "backups" "conf" "data" "logs" "temp"
+      do
+        rm -rf $out/app/$path
+        ln -s ${baseStatePath}/${baseVersion}/$path $out/app/$path
+      done
+
+      makeWrapper "$out/app/bin/youtrack.sh" "$out/bin/youtrack" \
+        --prefix PATH : "$out/libexec/app:${lib.makeBinPath [ jdk17 gawk ]}" \
+        --set FJ_JAVA_EXEC "${jdk17}/bin/java" \
+        --set JRE_HOME ${jdk17}
+
+      runHook postInstall
+    '';
+
+    inherit meta;
+  };
+in {
+  # We use the old YouTrack packaing still for 2022.3, because changing would
+  # change the data structure.
+  youtrack_2022_3 = stdenv.mkDerivation rec {
+    pname = "youtrack";
+    version = "2022.3.65371";
+    baseVersion = "2022.3";
+
+    jar = fetchurl {
+      url = "https://download.jetbrains.com/charisma/${pname}-${version}.jar";
+      sha256 = "sha256-NQKWmKEq5ljUXd64zY27Nj8TU+uLdA37chbFVdmwjNs=";
+    };
+
+    nativeBuildInputs = [ makeWrapper ];
+
+    dontUnpack = true;
+
+    installPhase = ''
+      runHook preInstall
+      makeWrapper ${jdk17}/bin/java $out/bin/youtrack \
+        --add-flags "\$YOUTRACK_JVM_OPTS -jar $jar" \
+        --prefix PATH : "${lib.makeBinPath [ gawk ]}" \
+        --set JRE_HOME ${jdk17}
+      runHook postInstall
+    '';
+
+    inherit meta;
+  };
+
+  youtrack_2023_1 = generic {
+    version = "2023.1.10106";
+    hash = "sha256-ZH8vky7ixyzuRiMQ/KzVx4dBz/UPz03w5OBTw21OiM8=";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdeaa125e6f7..374a26d65f7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26792,7 +26792,8 @@ with pkgs;
 
   yaws = callPackage ../servers/http/yaws { };
 
-  youtrack = callPackage ../servers/jetbrains/youtrack.nix { };
+  inherit (callPackage ../servers/jetbrains/youtrack {})
+    youtrack_2022_3 youtrack_2023_1;
 
   zabbixFor = version: rec {
     agent = (callPackages ../servers/monitoring/zabbix/agent.nix {}).${version};
