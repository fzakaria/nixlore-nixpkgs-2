From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] collectd: clean up building with custom plugins
Date: Wed, 18 Aug 2021 21:45:00 +0000
Message-ID: <134352.rc691625976@nixpkgs.nixlore.dev>
In-Reply-To: <134352.patch.4dacd7461fa6@nixpkgs.nixlore.dev>
References: <134352@nixpkgs.nixlore.dev> <134352.patch.4dacd7461fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134352#discussion_r691625976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/collectd/plugins.nix b/pkgs/tools/system/collectd/plugins.nix
> @@ -43,302 +46,95 @@
> [...]
> -            pluginAttrs = builtins.getAttr plugin plugins;
> -          in
> -          if pluginAttrs ? "buildInputs"
> -          then pluginAttrs.buildInputs
> -          else [];
> +    if plugins ? ${plugin} && plugins.${plugin} ? buildInputs
> +    then plugins.${plugin}.buildInputs
> +    else [];

```suggestion
    lib.optional (plugins ? ${plugin} && plugins.${plugin} ? buildInputs) plugins.${plugin}.buildInputs;
```
