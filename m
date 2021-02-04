From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ttyd: 1.6.1 -> 1.6.3, generate blob from source
Date: Thu, 04 Feb 2021 19:40:43 +0000
Message-ID: <110978.rc570495229@nixpkgs.nixlore.dev>
In-Reply-To: <110978.patch.9a71251fd2cf@nixpkgs.nixlore.dev>
References: <110978@nixpkgs.nixlore.dev> <110978.patch.9a71251fd2cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110978#discussion_r570495229
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ttyd/default.nix b/pkgs/servers/ttyd/default.nix
> @@ -1,30 +1,62 @@
> [...]
> +  # generate it ourselves. We do this not only to keep everything honest, but
> +  # also to facilitate easy overriding/patching of this package. Changes to the
> +  # html/ subdirectory wouldn't have any effect without regenerating src/html.h.
> +  preBuild =
> +    let
> +      yarnNixFile = runCommand "yarn.nix" {}
> +        "${yarn2nix}/bin/yarn2nix --lockfile ${src}/html/yarn.lock --no-patch --builtin-fetchgit > $out";
> +      yarnNix = callPackage yarnNixFile {};

This does import from derivation, which we don't allow in nixpkgs.
