From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add `stdenv.isAvailable pkg`
Date: Tue, 25 Jul 2023 09:02:09 +0000
Message-ID: <245322.rc1273228825@nixpkgs.nixlore.dev>
In-Reply-To: <245322.patch.4141be04fe0f@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev> <245322.patch.4141be04fe0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322#discussion_r1273228825
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -437,6 +445,52 @@ let
> [...]
> +          );
> +        };
> +        target = {
> +          bad = internStringifiable (
> +            lib.concatMap (pkg: pkg.meta.availability.target.bad or []) referencesOnHost ++
> +            meta.badTargetPlatforms or []
> +          );
> +        };


@Artturin, I would appreciate your feedback on whether or not I got the phase offsets right here. I think I did but I'm not super-confident of that.
