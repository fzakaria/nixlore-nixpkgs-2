From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Mon, 22 Jan 2024 01:59:58 +0000
Message-ID: <259275.rc1461280098@nixpkgs.nixlore.dev>
In-Reply-To: <259275.patch.a33b02fa9d66@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev> <259275.patch.a33b02fa9d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#discussion_r1461280098
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
> @@ -1,23 +1,30 @@
> [...]
> +, vendorHash ? "sha256-YNcQtjPGQ0XMSog+sWlH4lG/QdbdI0Lyh/fUGqQUFaY="
>  }:
> +
>  let
> +  attrsToModules = attrs:
> +    builtins.map ({name, repo, version}: "${repo}") attrs;
> +  attrsToSources = attrs:
> +    builtins.map ({name, repo, version}: "${repo}@${version}") attrs;

Since `attrsToSources` is only used as args for a shellscript loop, I suggest we add `lib.escapeShellArg` just in case.

```suggestion
  attrsToModules = map (plugin: plugin.repo);
  attrsToSources = map ({ repo, version, ... }: lib.escapeShellArg "${repo}@${version}");
```
