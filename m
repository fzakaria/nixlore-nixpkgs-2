From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: plugins and themes as attrs
Date: Sat, 14 Jan 2023 11:50:23 +0000
Message-ID: <210686.rc1070255118@nixpkgs.nixlore.dev>
In-Reply-To: <210686.patch.748c2b416c96@nixpkgs.nixlore.dev>
References: <210686@nixpkgs.nixlore.dev> <210686.patch.748c2b416c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210686#discussion_r1070255118
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -106,62 +106,36 @@ let
> [...]
> -                # Installing simply means copying all files to the output directory
> -                installPhase = "mkdir -p $out; cp -R * $out/";
> -              };
> -            # And then pass this theme to the themes list like this:
> -            in [ embedPdfViewerPlugin ]
> +            with pkgs.wordpressPackages.plugins; {
> +              inherit embed-pdf-viewer-plugin;
> +            }

```suggestion
            {
              inherit (pkgs.wordpressPackages.plugins) embed-pdf-viewer-plugin;
            }
```

It's trivial to avoid `with` here, so we should
