From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Fri, 13 May 2022 07:19:18 +0000
Message-ID: <172736.rc872074357@nixpkgs.nixlore.dev>
In-Reply-To: <172736.rc871762428@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.rc871762428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r872074357
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -312,3 +312,108 @@ buildImage {
> [...]
> +The behavior doesn't match nix-shell exactly and this function may not work correctly for e.g. fixed-output derivations, CA derivations, impure derivations and other special types of derivations.
> +:::
> +
> +`drv`
> +
> +: The derivation whose environment this docker image should be based on.
> +
> +    Adding additional packages to the docker image is possible by e.g. extending the list of `buildInputs` of this derivation like

Maybe `nativeBuildInputs` is a better example, as that is the typical attr that should be used in a `nix-shell`. (It has tab completion and strictDeps support)

Of course `buildInputs` is valid for libraries you're building with.
