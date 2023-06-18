From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixStatic: Fix darwin.
Date: Sun, 18 Jun 2023 23:32:53 +0000
Message-ID: <235990.rc1233406368@nixpkgs.nixlore.dev>
In-Reply-To: <235990.rc1232991498@nixpkgs.nixlore.dev>
References: <235990@nixpkgs.nixlore.dev> <235990.rc1232991498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235990#discussion_r1233406368
X-GitHub-Login: uri-canva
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

Done, you're right much better now, thank you!
