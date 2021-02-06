From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iosevka: 3.7.1 -> 4.5.0, revise build plan system
Date: Sat, 06 Feb 2021 23:38:31 +0000
Message-ID: <111878.rc571504085@nixpkgs.nixlore.dev>
In-Reply-To: <111878.patch.44458a8059da@nixpkgs.nixlore.dev>
References: <111878@nixpkgs.nixlore.dev> <111878.patch.44458a8059da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111878#discussion_r571504085
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -1,17 +1,15 @@
> [...]
> -#
> -#   design = [
> -#     "sans"
> -#     "expanded"
> -#   ];
> -# };
> +{ stdenv, lib, pkgs, fetchFromGitHub, nodejs, nodePackages, ttfautohint-nox
> +  # Custom font set options.

Maybe we could support both, and just check `if builtins.isAttrs privateBuildPlan then "use remarshal" else "use privateBuildPlanPath"`. I personally like using Nix to write configs and have it be translated to JSON / TOML / what have you.
