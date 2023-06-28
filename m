From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searxng: unstable-2023-05-19 -> unstable-2023-06-26
Date: Wed, 28 Jun 2023 09:24:04 +0000
Message-ID: <240285.rc1244942141@nixpkgs.nixlore.dev>
In-Reply-To: <240285.patch.d129a6767eb4@nixpkgs.nixlore.dev>
References: <240285@nixpkgs.nixlore.dev> <240285.patch.d129a6767eb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240285#discussion_r1244942141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/searxng/default.nix b/pkgs/servers/web-apps/searxng/default.nix
> @@ -50,6 +51,9 @@ python3.pkgs.buildPythonApplication rec {
>      # Create a symlink for easier access to static data
>      mkdir -p $out/share
>      ln -s ../${python3.sitePackages}/searx/static $out/share/
> +
> +    # copy config schema for the limiter
> +    cp searx/botdetection/limiter.toml $out/${python3.sitePackages}/searx/botdetection/limiter.toml

Upstream could easily do this with python packaging itself but whatever
