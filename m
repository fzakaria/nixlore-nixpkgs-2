From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use subcommands in plugin updaters
Date: Mon, 10 Apr 2023 18:08:59 +0000
Message-ID: <223164.rc1161952126@nixpkgs.nixlore.dev>
In-Reply-To: <223164.patch.12c176a5e6ef@nixpkgs.nixlore.dev>
References: <223164@nixpkgs.nixlore.dev> <223164.patch.12c176a5e6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223164#discussion_r1161952126
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/update.py b/pkgs/applications/editors/vim/plugins/update.py
> @@ -118,34 +121,39 @@ def plugin2nix(self, pdesc: PluginDesc, plugin: pluginupdate.Plugin) -> str:
> [...]
> +
>  def main():
>  
>      global luaPlugins
>      luaPlugins = run_nix_expr(GET_PLUGINS_LUA)
>  
> +    with open("pkgs/applications/editors/vim/plugins/get-plugins.nix") as f:
> +        GET_PLUGINS = f.read()

is this required for the change? this looks like an unrelated refactor to me
