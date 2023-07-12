From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Wed, 12 Jul 2023 19:16:33 +0000
Message-ID: <243062.rc1261628524@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1261628524
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
> @@ -0,0 +1,62 @@
> +{
> +  pkgs,
> +  # will be run with an `out_link` environment variable, which it is expected to
> +  # use as the `--out-link` destination.
> +  # Example: `nix-build --out-link $out_link`
> +  buildCommand,

coupling through env vars should be avoided. just have `buildCommand` print the path it created on stdout and use that in scripts.
