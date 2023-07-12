From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Wed, 12 Jul 2023 19:16:47 +0000
Message-ID: <243062.rc1261628785@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1261628785
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # `--no-css-inject`: without this flag, it seems that only CSS is auto-reloaded.
> +  # https://www.npmjs.com/package/live-server
> +  server = pkgs.writeShellScriptBin "server" ''
> +    ${pkgs.nodePackages_latest.live-server + /bin/live-server} \
> +      --verbose \
> +      --no-css-inject \
> +      --open=${indexPath} \
> +      $serve

this seems to work just as well with
```suggestion
      --open=result/${outputPath}/${indexPath} \
      $out
```
and gets *actual* atomic replacements, no copies needed.
