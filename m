From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: add configDir option
Date: Tue, 30 Nov 2021 12:04:20 +0000
Message-ID: <147248.rc759212096@nixpkgs.nixlore.dev>
In-Reply-To: <147248.patch.768d0d6098c6@nixpkgs.nixlore.dev>
References: <147248@nixpkgs.nixlore.dev> <147248.patch.768d0d6098c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147248#discussion_r759212096
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -19,8 +19,20 @@ let
>      "${wrappedPlugins}/libexec/netdata/plugins.d"
>    ] ++ cfg.extraPluginPaths;
>  
> +  configDirectory = pkgs.runCommand "netdata-config-d" { } ''
> +    mkdir -p $out
> +    cp -r ${cfg.package}/lib/netdata/conf.d/* $out

No need to copy all config files:
```
2021-11-30 14:55:53: apps.plugin ERROR : MAIN : PROCFILE: Cannot open file '/etc/netdata/conf.d/apps_groups.conf' (errno 2, No such file or directory)
2021-11-30 14:55:53: apps.plugin INFO  : MAIN : Cannot read process groups configuration file '/etc/netdata/conf.d/apps_groups.conf'. Will try '/nix/store/7p35219vghilw3zp5v0zd2j1anyj5qyj-netdata-1.31.0/lib/netdata/conf.d/apps_groups.conf'
2021-11-30 14:55:53: apps.plugin INFO  : MAIN : Loaded config file '/nix/store/7p35219vghilw3zp5v0zd2j1anyj5qyj-netdata-1.31.0/lib/netdata/conf.d/apps_groups.conf'
2021-11-30 14:55:53: apps.plugin INFO  : MAIN : started on pid 60619
...
2021-11-30 14:55:53: go.d INFO: main[main] looking for 'cockroachdb.conf' in [/etc/netdata/conf.d/go.d /nix/store/7p35219vghilw3zp5v0zd2j1anyj5qyj-netdata-1.31.0/lib/netdata/conf.d/go.d]
2021-11-30 14:55:53: go.d INFO: main[main] found '/nix/store/7p35219vghilw3zp5v0zd2j1anyj5qyj-netdata-1.31.0/lib/netdata/conf.d/go.d/cockroachdb.conf
...
```

```diff
diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 3b3db7c9133..1f028cd4341 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -21,7 +21,6 @@ let

   configDirectory = pkgs.runCommand "netdata-config-d" { } ''
     mkdir -p $out
-    cp -r ${cfg.package}/lib/netdata/conf.d/* $out
     chmod -R +w $out
     ${concatStringsSep "\n" (mapAttrsToList (path: file: ''
         mkdir -p "$out/$(dirname ${path})"

```
