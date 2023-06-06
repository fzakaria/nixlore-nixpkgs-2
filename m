From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pufferpanel: build frontend from source
Date: Tue, 06 Jun 2023 09:18:20 +0000
Message-ID: <234124.rc1219260511@nixpkgs.nixlore.dev>
In-Reply-To: <234124.rc1219142105@nixpkgs.nixlore.dev>
References: <234124@nixpkgs.nixlore.dev> <234124.rc1219142105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234124#discussion_r1219260511
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pufferpanel/default.nix b/pkgs/servers/pufferpanel/default.nix
> @@ -1,43 +1,59 @@
> [...]
> -, pathDeps ? [ ]
> +, applyPatches
> +, buildGoModule
> +, pkgsBuildBuild # buildNpmPackage
> +, makeWrapper
> +, go-swag
>  , nixosTests
> +, pathDeps ? [ ]

This was added in #128243 when package was introduced, not sure why though. If this won’t be considered a breaking change for backport, I’m all in for removing it.
