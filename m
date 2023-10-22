From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: remove assumption of exactly two cross stages
Date: Sun, 22 Oct 2023 06:01:50 +0000
Message-ID: <251299.rc1367843202@nixpkgs.nixlore.dev>
In-Reply-To: <251299.rc1316811430@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev> <251299.rc1316811430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299#discussion_r1367843202
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -98,20 +98,26 @@ stageFuns: let
> [...]
> +        adjacentPackages =
> +          let
> +            # search backwards from `stage` for the most recent stage containing packages which execute on `on` and target `for`
> +            seek = stage: { on, for }@args:
> +              if on  == stage.stdenv.hostPlatform &&
> +                 for == stage.stdenv.targetPlatform
> +              then stage
> +              else seek stage.stdenv.__bootPackages args;

> I don't know if a lack of `__bootPackages` signifies the end of the list, so maybe the above doesn't make sense.

Technically the earliest stage is the `bootstrap-files`, and it lacks a `__bootPackages` attribute (it is the only stage which lacks this attribute) -- the check you've added is useful here.
