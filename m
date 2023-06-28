From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Separate cache and unwrapped derivations
Date: Wed, 28 Jun 2023 21:55:31 +0000
Message-ID: <238177.rc1245808531@nixpkgs.nixlore.dev>
In-Reply-To: <238177@nixpkgs.nixlore.dev>
References: <238177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238177#discussion_r1245808531
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
> @@ -32,30 +44,77 @@
> [...]
> +            ''
> +              mkdir -p $out/artifacts/engine/common
> +              ${lndir}/bin/lndir -silent ${artifact} $out/artifacts/engine/common
> +            '';
> +          mkPlatformArtifactLinkCommand = { artifact, os, architecture, variant ? null }:
> +            let
> +              artifactDirectory = "${os}-${architecture}${lib.optionalString (variant != null) "-${variant}"}";
> +            in

Can you try to reduce the nested let ins here? Having more variables in a higher scope would be probably preferable.
