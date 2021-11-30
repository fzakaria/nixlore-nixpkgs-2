From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Tue, 30 Nov 2021 11:35:48 +0000
Message-ID: <148006.rc759191630@nixpkgs.nixlore.dev>
In-Reply-To: <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev> <148006.patch.c086874451e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#discussion_r759191630
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -15,80 +34,123 @@ rec {
> [...]
> -            mkdir -p $dropinDir/plugins
> -            for plugin in ${toString pSrcs}; do
> -              cp -v $plugin $dropinDir/plugins/$(stripHash $plugin)
> -            done
> -          '';
> -        });
> +        nativeBuildInputs = [ eclipse ];
> +      });

This shouldn't be used under normal circumstances, but it needs to be here for two reasons.
- Backwards compatibility.
- Plugins which aren't published in p2 repos. This is *extremely* rare these days in the Eclipse ecosystem!
