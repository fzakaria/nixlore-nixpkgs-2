From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: check cargoSha256 in update script
Date: Thu, 05 May 2022 23:14:23 +0000
Message-ID: <162815.rc866385920@nixpkgs.nixlore.dev>
In-Reply-To: <162815.patch.1b2c2c0219c8@nixpkgs.nixlore.dev>
References: <162815@nixpkgs.nixlore.dev> <162815.patch.1b2c2c0219c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162815#discussion_r866385920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -109,10 +118,86 @@ def plugin2nix(self, pdesc: PluginDesc, plugin: pluginupdate.Plugin) -> str:
> [...]
> +        if len(stack) == 0:
> +            last_plugins_line = line_num
> +            break
> +
> +    plugins = overrides[first_plugins_line:last_plugins_line]
> +
> +    plugin_def_lines = {
> +        line for line in plugins if re.search(r"^\s\s[a-zA-Z0-9-_]*\s=", line)

That is not quite right. There can also be two == or none I think.
