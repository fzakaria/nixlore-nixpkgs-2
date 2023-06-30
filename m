From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 12:06:07 +0000
Message-ID: <240433.rc1247789346@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1247736056@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1247736056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1247789346
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -80,122 +117,95 @@ rec {
> [...]
> -        '' + ''
> -          ${commonPreHook}
> -          ${extraPreHook}
> -        '';
> +        extraBuildInputs = [ prevStage.darwin.CF ];
> +
> +        preHook =
> +          ''

I pushed an update that fixes the formatting here.
