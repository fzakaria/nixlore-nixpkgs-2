From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Fri, 07 May 2021 22:28:20 +0000
Message-ID: <115011.rc628577951@nixpkgs.nixlore.dev>
In-Reply-To: <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev> <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#discussion_r628577951
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune.cr/default.nix b/pkgs/applications/editors/kakoune.cr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  format = "shards";
> +  shardsFile = ./shards.nix;
> +  lockFile = ./shard.lock;
> +
> +  postInstall = ''
> +    install -Dm555 share/kcr/commands/*/kcr-* -t $out/bin
> +    install -Dm444 $icon $out/share/icons/hicolor/scalable/apps/${icon.name}

```suggestion
    install -Dm444 ${icon} -t $out/share/icons/hicolor/scalable/apps/${icon.name}
```
`$icon` implies a (non-existent) environment variable, whereas `${icon}` is a Nix substitution.
