From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: check cargoSha256 in update script
Date: Wed, 11 May 2022 23:40:59 +0000
Message-ID: <162815.rc870833285@nixpkgs.nixlore.dev>
In-Reply-To: <162815.rc866385920@nixpkgs.nixlore.dev>
References: <162815@nixpkgs.nixlore.dev> <162815.rc866385920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162815#discussion_r870833285
X-GitHub-Login: austinbutler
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

Basically here I am looking for lines like `clang_complete = super.clang_complete.overrideAttrs (old: {`. In what use case would it be `something ==`? And for the none case I don't know why that would apply either.
