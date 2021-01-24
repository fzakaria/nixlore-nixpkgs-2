From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Sun, 24 Jan 2021 11:04:22 +0000
Message-ID: <110512.rc563274923@nixpkgs.nixlore.dev>
In-Reply-To: <110512.patch.226299e1a2e8@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev> <110512.patch.226299e1a2e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#discussion_r563274923
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
> @@ -70,13 +70,13 @@ let
> [...]
>          '';
>        };
>  in
>  {
>    mkDerivation = args: stdenv.mkDerivation (args // defaults args);
>  
> -  inherit withPackages withPackages';
> +  inherit withPackages withPackages' agdaLib;

Why are we returning `agdaLib` from a function that took the same `agdaLib` as an input. Doesn't seem to be much purpose for this?
