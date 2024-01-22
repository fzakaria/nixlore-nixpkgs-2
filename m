From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Mon, 22 Jan 2024 02:14:55 +0000
Message-ID: <259275.rc1461287087@nixpkgs.nixlore.dev>
In-Reply-To: <259275.patch.a33b02fa9d66@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev> <259275.patch.a33b02fa9d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#discussion_r1461287087
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
> @@ -35,7 +42,34 @@ buildGoModule {
> [...]
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [ gnused installShellFiles ];
> +
> +  modBuildPhase = ''
> +    for module in ${builtins.toString (attrsToModules externalPlugins)}; do
> +      sed -i "/standard/a _ \"$module\"" ./cmd/caddy/main.go
> +    done

We could probably do without `sed` here and further below. Something like this maybe?

```suggestion
    substituteInPlace ./cmd/caddy/main.go \
      --replace "  // plug in Caddy modules here" "${
        lib.concatMapStringsSep "\\n"
          (module: "  _ ${module}")
          (attrsToModules externalPlugins)
      }"
```
