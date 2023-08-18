From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openarena: cleanup
Date: Fri, 18 Aug 2023 13:00:56 +0000
Message-ID: <249902.rc1298425356@nixpkgs.nixlore.dev>
In-Reply-To: <249902.patch.b3e88d6573fe@nixpkgs.nixlore.dev>
References: <249902@nixpkgs.nixlore.dev> <249902.patch.b3e88d6573fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249902#discussion_r1298425356
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openarena/default.nix b/pkgs/games/openarena/default.nix
> @@ -1,43 +1,96 @@
> [...]
>      homepage = "http://openarena.ws/";
> -    maintainers = [ lib.maintainers.wyvie ];
> -    platforms = [ "i386-linux" "x86_64-linux" ];
> -    license = lib.licenses.gpl2;
> +    license = lib.licenses.gpl2Plus;
> +    mainProgram = "openarena";
> +    maintainers = with lib.maintainers; [ wyvie ];
> +    platforms = [ "i386-linux" "x86_64-linux" ] ++ lib.platforms.darwin;

I’m not sure this will even actually work, but the upstream app bundles are for x86 and PPC (no 64-bit builds as far as I can tell).

```suggestion
    platforms = [ "i386-linux" "i686-darwin" "x86_64-linux" ];
```
