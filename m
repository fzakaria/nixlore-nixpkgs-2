From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixStatic: Fix darwin.
Date: Sat, 17 Jun 2023 08:19:53 +0000
Message-ID: <235990.rc1232991498@nixpkgs.nixlore.dev>
In-Reply-To: <235990.patch.42b5817e6b94@nixpkgs.nixlore.dev>
References: <235990@nixpkgs.nixlore.dev> <235990.patch.42b5817e6b94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235990#discussion_r1232991498
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -259,6 +259,11 @@ let
>        overlays = [ (self': super': {
>          pkgsStatic = super';
>        })] ++ overlays;
> +    } // {
> +      crossSystem = {
> +        isStatic = true;
> +        parsed = stdenv.hostPlatform.parsed;
> +      };

Can we combine this with the case for Linux below?  It's a bit confusing to see the generic crossSystem defined, and then immediately be overridden on Linux.
