From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sat, 05 Nov 2022 01:22:13 +0000
Message-ID: <192285.c1304367890@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1304367890
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Summary**

- Set `PropagatesReloadTo` in the correct section of the `akkoma-config` service unit,
- move environment setup from `akkoma` service unit into a wrapper script (previously just used for release cookie),
- add a wrapper around `pleroma_ctl` using that script, with installation controlled by `config.services.akkoma.installWrapper` (default `true`), for easy administration of the instance,
- issue a warning if wrapper is installed but sudo disabled,
- adjust documentation to
    - use wrapper,
    - enable nginx slice module for media proxy config, and
    - correct media proxy config comments.

**Diff**
````diff
diff --git a/nixos/modules/services/web-apps/akkoma.md b/nixos/modules/services/web-apps/akkoma.md
index ee9f0512301..5689e588887 100644
--- a/nixos/modules/services/web-apps/akkoma.md
+++ b/nixos/modules/services/web-apps/akkoma.md
@@ -46,7 +46,7 @@ After the Akkoma service is running, the administration utility can be used to
 administrative user can be created with
 
```ShellSession
-$ sudo -u akkoma pleroma_ctl user new <nickname> <email> --admin --moderator --password <password>
+$ pleroma_ctl user new <nickname> <email> --admin --moderator --password <password>
 ```
 
 ## Proxy configuration {#modules-services-akkoma-proxy-configuration}
@@ -78,6 +78,9 @@ Without the media proxy function, Akkoma does not store any remote media like pi
 locally, and clients have to fetch them directly from the source server.
 
 ```nix
+# Enable nginx slice module distributed with Tengine
+services.nginx.package = pkgs.tengine;
+
 # Enable media proxy
 services.akkoma.config.":pleroma".":media_proxy" = {
   enabled = true;
@@ -107,7 +110,7 @@ nginx.virtualHosts."cache.fediverse.example.com" = {
       proxy_cache_key $host$uri$is_args$args$slice_range;
       proxy_set_header Range $slice_range;

-      # Decouple client and upstream requests
+      # Decouple proxy and upstream responses
       proxy_buffering on;
       proxy_cache_lock on;
       proxy_ignore_client_abort on;
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index 613a6adce89..9bf3ebaecf2 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -269,16 +269,38 @@ let
     '';
   };

-  cookieWrapper = name: pkgs.writeShellApplication {
-    inherit name;
+  envWrapper = pkgs.writeShellApplication {
+    name = "akkoma-env";
     text = ''
-      RELEASE_COOKIE="''${RELEASE_COOKIE:-$(<"''${RUNTIME_DIRECTORY:-/run/akkoma}/cookie")}" \
-        exec "${cfg.package}/bin/${name}" "$@"
+      cmd="$1"
+      shift
+
+      RUNTIME_DIRECTORY="''${RUNTIME_DIRECTORY:-/run/akkoma}"
+      AKKOMA_CONFIG_PATH="$RUNTIME_DIRECTORY/config.exs" \
+      ERL_EPMD_ADDRESS="${cfg.dist.address}" \
+      ERL_EPMD_PORT="${toString cfg.dist.epmdPort}" \
+      ERL_FLAGS="${concatStringsSep " " [
+        "-kernel inet_dist_use_interface '${erlAddr cfg.dist.address}'"
+        "-kernel inet_dist_listen_min ${toString cfg.dist.portMin}"
+        "-kernel inet_dist_listen_max ${toString cfg.dist.portMax}"
+      ]}" \
+      RELEASE_COOKIE="$(<"$RUNTIME_DIRECTORY/cookie")" \
+        exec "${cfg.package}/bin/$cmd" "$@"
     '';
   };

-  pleroma = cookieWrapper "pleroma";
-  pleromaCtl = cookieWrapper "pleroma_ctl";
+  userWrapper = pkgs.writeShellApplication {
+    name = "pleroma_ctl";
+    text = ''
+      if [ "''${1-}" == "update" ]; then
+        echo "OTP releases are not supported on NixOS." >&2
+        exit 64
+      fi
+
+      exec sudo -u ${escapeShellArg cfg.user} \
+        "${envWrapper}/bin/akkoma-env" pleroma_ctl "$@"
+    '';
+  };

   socketScript = if isAbsolutePath web.http.ip
     then writeShell {
@@ -405,6 +427,15 @@ in {
         '';
       };

+      installWrapper = mkOption {
+        type = types.bool;
+        default = true;
+        description = mdDoc ''
+          Whether to install a wrapper around `pleroma_ctl` to simplify administration of the
+          Akkoma instance.
+        '';
+      };
+
       termsOfService = mkOption {
         type = with types; nullOr path;
         default = null;
@@ -781,6 +812,11 @@ in {
   };

   config = mkIf cfg.enable {
+    warnings = optionals (!config.security.sudo.enable) [''
+      The pleroma_ctl wrapper enabled by the installWrapper option relies on
+      sudo, which appears to have been disabled through security.sudo.enable.
+    ''];
+
     users = {
       users."${cfg.user}" = {
         description = "Akkoma user";
@@ -797,8 +833,8 @@ in {
       description = "Akkoma social network configuration";
       reloadTriggers = [ configFile ] ++ secretPaths;

+      unitConfig.PropagatesReloadTo = [ "akkoma.service" ];
       serviceConfig = {
-        PropagateReloadTo = [ "akkoma.service" ];
         Type = "oneshot";
         RemainAfterExit = true;
         UMask = "0077";
@@ -856,17 +892,6 @@ in {
       confinement.packages = runtimeInputs;
       path = runtimeInputs;

-      environment = {
-        AKKOMA_CONFIG_PATH = "%t/akkoma/config.exs";
-        ERL_EPMD_ADDRESS = cfg.dist.address;
-        ERL_EPMD_PORT = toString cfg.dist.epmdPort;
-        ERL_FLAGS = concatStringsSep " " [
-          "-kernel inet_dist_use_interface '${erlAddr cfg.dist.address}'"
-          "-kernel inet_dist_listen_min ${toString cfg.dist.portMin}"
-          "-kernel inet_dist_listen_max ${toString cfg.dist.portMax}"
-        ];
-      };
-
       serviceConfig = {
         Type = "exec";
         User = cfg.user;
@@ -890,10 +915,10 @@ in {
               "${val.package}:${staticDir}/frontends/${val.name}/${val.ref}:norbind")
             cfg.frontends;

-        ExecStartPre = "${pleromaCtl}/bin/pleroma_ctl migrate";
-        ExecStart = "${pleroma}/bin/pleroma start";
+        ExecStartPre = "${envWrapper}/bin/akkoma-env pleroma_ctl migrate";
+        ExecStart = "${envWrapper}/bin/akkoma-env pleroma start";
         ExecStartPost = socketScript;
-        ExecStop = "${pleroma}/bin/pleroma stop";
+        ExecStop = "${envWrapper}/bin/akkoma-env pleroma stop";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";

         ProtectProc = "noaccess";
@@ -939,7 +964,7 @@ in {
       };
     };

-    environment.systemPackages = [ pleromaCtl ];
+    environment.systemPackages = mkIf (cfg.installWrapper) [ userWrapper ];

     services.nginx.virtualHosts = mkIf (cfg.nginx != null) {
       ${web.url.host} = mkMerge [ cfg.nginx {
diff --git a/nixos/modules/services/web-apps/akkoma.xml b/nixos/modules/services/web-apps/akkoma.xml
index bc79f910d8c..d06729ca281 100644
--- a/nixos/modules/services/web-apps/akkoma.xml
+++ b/nixos/modules/services/web-apps/akkoma.xml
@@ -59,7 +59,7 @@ services.akkoma.config = {
       with
     </para>
     <programlisting>
-$ sudo -u akkoma pleroma_ctl user new &lt;nickname&gt; &lt;email&gt; --admin --moderator --password &lt;password&gt;
+$ pleroma_ctl user new &lt;nickname&gt; &lt;email&gt; --admin --moderator --password &lt;password&gt;
 </programlisting>
   </section>
   <section xml:id="modules-services-akkoma-proxy-configuration">
@@ -95,6 +95,9 @@ services.nginx = {
         fetch them directly from the source server.
       </para>
       <programlisting language="nix">
+# Enable nginx slice module distributed with Tengine
+services.nginx.package = pkgs.tengine;
+
 # Enable media proxy
 services.akkoma.config.&quot;:pleroma&quot;.&quot;:media_proxy&quot; = {
   enabled = true;
@@ -124,7 +127,7 @@ nginx.virtualHosts.&quot;cache.fediverse.example.com&quot; = {
       proxy_cache_key $host$uri$is_args$args$slice_range;
       proxy_set_header Range $slice_range;

-      # Decouple client and upstream requests
+      # Decouple proxy and upstream responses
       proxy_buffering on;
       proxy_cache_lock on;
       proxy_ignore_client_abort on;
````
