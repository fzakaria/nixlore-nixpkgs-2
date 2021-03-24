From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Wed, 24 Mar 2021 04:32:06 +0000
Message-ID: <115011.rc600158787@nixpkgs.nixlore.dev>
In-Reply-To: <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev> <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#discussion_r600158787
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune.cr/default.nix b/pkgs/applications/editors/kakoune.cr/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  format = "shards";
> +  shardsFile = ./shards.nix;
> +  lockFile = ./shard.lock;
> +
> +  postInstall = ''
> +    install -Dm555 share/kcr/commands/*/kcr-* -t $out/bin
> +    install -Dm444 $icon $out/share/icons/hicolor/scalable/apps/${icon.name}
> +    install -Dm444 $out/share/applications share/kcr/applications/kakoune.desktop

sorry, this should be:
```
install -Dm444 -t $out/share/applications share/kcr/applications/kakoune.desktop
```

Notice the `-t`.
