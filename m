From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] collectd: clean up building with custom plugins
Date: Wed, 18 Aug 2021 21:44:30 +0000
Message-ID: <134352.rc691625710@nixpkgs.nixlore.dev>
In-Reply-To: <134352.patch.4dacd7461fa6@nixpkgs.nixlore.dev>
References: <134352@nixpkgs.nixlore.dev> <134352.patch.4dacd7461fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134352#discussion_r691625710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
> @@ -43,302 +46,95 @@
> [...]
> -    else (map (plugin: "--enable-${plugin}") enabledPlugins) ++
> -    (map (plugin: "--disable-${plugin}")
> -      (builtins.filter (plugin: ! builtins.elem plugin enabledPlugins)
> -        (builtins.attrNames plugins))
> -    );
> +    else
> +      [ "--disable-all-plugins" ]
> +      ++ (map (plugin: "--enable-${plugin}") enabledPlugins);

```suggestion
  configureFlags = lib.optional (enabledPlugins != null) ([ "--disable-all-plugins" ]
    ++ (map (plugin: "--enable-${plugin}") enabledPlugins));

```
