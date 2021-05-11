From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sozu: 0.11.56 -> 0.12.0, nixos/sozu: init
Date: Tue, 11 May 2021 00:52:42 +0000
Message-ID: <120010.rc629774373@nixpkgs.nixlore.dev>
In-Reply-To: <120010.rc629263280@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev> <120010.rc629263280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010#discussion_r629774373
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
> @@ -0,0 +1,303 @@
> [...]
> +    ];
> +
> +    users.users.sozu = {
> +      description = "Sozu Daemon User";
> +      isSystemUser = true;
> +    };
> +
> +    systemd.services.sozu = {

Have you validated that the `sozuctl ... reload` command works? I can't seem to have any success with it.

Here is my machine configuration:
```nix
  services.httpd.enable = true;
  services.httpd.adminAddr = "webmaster@example.org";

  services.httpd.virtualHosts.site0 = {
    listen = [ { ip = "0.0.0.0"; port = 8080; } ];
    documentRoot = pkgs.writeTextDir "index.html" "<html>this is site #0</html>";
  };

  services.httpd.virtualHosts.site1 = {
    listen = [ { ip = "0.0.0.0"; port = 8081; } ];
    documentRoot = pkgs.writeTextDir "index.html" "<html>this is site #1</html>";
  };

  services.httpd.virtualHosts.site2 = {
    listen = [ { ip = "0.0.0.0"; port = 8082; } ];
    documentRoot = pkgs.writeTextDir "index.html" "<html>this is site #2</html>";
  };

  services.httpd.virtualHosts.site3 = {
    listen = [ { ip = "0.0.0.0"; port = 8083; } ];
    documentRoot = pkgs.writeTextDir "index.html" "<html>this is site #3</html>";
  };

  services.sozu.enable = true;
  services.sozu.settings.applications."applications.localhost" = {
    protocol = "http";
    frontends = [ { address = "0.0.0.0:80"; hostname = "localhost"; } ];
    backends = [
      { address = "127.0.0.1:8080"; }
      # toggle a few of these and hit `curl localhost`
      # { address = "127.0.0.1:8081"; }
      # { address = "127.0.0.1:8082"; }
      { address = "127.0.0.1:8083"; }
    ];
  };
```
Additionally, I applied this patch on top of your PR:
```patch
diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
index 75be7642644..9589677eea0 100644
--- a/nixos/modules/services/networking/sozu.nix
+++ b/nixos/modules/services/networking/sozu.nix
@@ -31,6 +31,7 @@ in
         Documentation <link xlink:href="https://github.com/sozu-proxy/sozu/blob/master/doc/configure.md">here</link>.
       '';
       type = types.submodule {
+        freeformType = format.type;
 
         options = {
           saved_state = mkOption {
@@ -268,29 +269,22 @@ in
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = with pkgs; [
-      sozu
-    ];
-
-    users.users.sozu = {
-      description = "Sozu Daemon User";
-      isSystemUser = true;
-    };
-
     systemd.services.sozu = {
       description = "Sozu - A HTTP reverse proxy, configurable at runtime, fast and safe, built in Rust.";
       after = [ "network.target" ];
       wants = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
 
+      reloadIfChanged = true;
+
       serviceConfig = {
+        DynamicUser = true;
         PIDFile = "/run/sozu/sozu.pid";
         ExecStart = "${cfg.package}/bin/sozu start --config ${configFile}";
         ExecReload = "${cfg.package}/bin/sozuctl --config ${configFile} reload";
         Restart = "on-failure";
-        User = "sozu";
         RuntimeDirectory = "sozu";
-        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
       };
 
     };
```
**NOTE:** the only relevant parts of this patch are `systemd.services.sozu.reloadIfChanged = true;` and the addition of `freeformType = format.type;` to make my testing easier.

When I toggle some of the backends on and off, then `reload`, I still hit all 4 backends. Any ideas? I've never used `sozu` before, so maybe I'm missing something fundamental...
