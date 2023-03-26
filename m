From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use subcommands in plugin updaters
Date: Sun, 26 Mar 2023 18:57:26 +0000
Message-ID: <223164.rc1148619429@nixpkgs.nixlore.dev>
In-Reply-To: <223164.patch.12c176a5e6ef@nixpkgs.nixlore.dev>
References: <223164@nixpkgs.nixlore.dev> <223164.patch.12c176a5e6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223164#discussion_r1148619429
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
> @@ -344,12 +344,43 @@ def __init__(
> [...]
> +        # TODO moved to add
> +        for plugin_line in args.add_plugins:
> +            print("using plugin_line", plugin_line)
> +            pdesc = PluginDesc.load_from_string(fetch_config, plugin_line)
> +            print(pdesc)
> +            append = [ pdesc ]
> +            editor.rewrite_input(fetch_config, args.input_file, editor.deprecated, append=append)
> +            # update()

```suggestion
```
