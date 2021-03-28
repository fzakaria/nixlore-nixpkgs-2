From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zabbix.agent2: init at 5.0.5
Date: Sun, 28 Mar 2021 20:26:30 +0000
Message-ID: <117538.rc602927936@nixpkgs.nixlore.dev>
In-Reply-To: <117538.rc602923746@nixpkgs.nixlore.dev>
References: <117538@nixpkgs.nixlore.dev> <117538.rc602923746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117538#discussion_r602927936
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +    installPhase = ''
> +      install -Dm0644 src/go/conf/zabbix_agent2.conf $out/etc/zabbix_agent2.conf
> +      install -Dm0755 src/go/bin/zabbix_agent2 $out/bin/zabbix_agent2
> +    '';
> +
> +    # run `go mod vendor` from the correct directory
> +    overrideModAttrs = (_oldAttrs : {

This seems to work?
```diff
diff --git a/pkgs/servers/monitoring/zabbix/agent2.nix b/pkgs/servers/monitoring/zabbix/agent2.nix
index f3c1be0f8e2..5f77528f48b 100644
--- a/pkgs/servers/monitoring/zabbix/agent2.nix
+++ b/pkgs/servers/monitoring/zabbix/agent2.nix
@@ -40,7 +40,7 @@ import ./versions.nix ({ version, sha256 }:
     # we need to manipulate a number of things for their build
     # system to properly work
     buildPhase = ''
-      cp -r vendor src/go/vendor
+      cd ../..
       make
     '';
 
@@ -49,12 +49,7 @@ import ./versions.nix ({ version, sha256 }:
       install -Dm0755 src/go/bin/zabbix_agent2 $out/bin/zabbix_agent2
     '';
 
-    # run `go mod vendor` from the correct directory
-    overrideModAttrs = (_oldAttrs : {
-      preConfigure = ''
-        cd src/go
-        '';
-    });
+    modRoot = "src/go";
 
     meta = with lib; {
       description = "An enterprise-class open source distributed monitoring solution (client-side agent)";

```
