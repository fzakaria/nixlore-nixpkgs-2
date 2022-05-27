From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex-coop: init at 0.pre+date=2022-05-14
Date: Fri, 27 May 2022 00:38:22 +0000
Message-ID: <174759.rc883186094@nixpkgs.nixlore.dev>
In-Reply-To: <174759.patch.c035336c8d6f@nixpkgs.nixlore.dev>
References: <174759@nixpkgs.nixlore.dev> <174759.patch.c035336c8d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174759#discussion_r883186094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64ex/generic.nix b/pkgs/games/sm64ex/generic.nix
> @@ -0,0 +1,83 @@
> [...]
> +        If you are not using an US baserom, you must overwrite the "region" attribute with either "eu" or "jp".
> +        If you would like to use patches sm64ex distributes as makeflags, add them to the "compileFlags" attribute.
> +      '';
> +    mainProgram = "sm64ex";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ ivar ];
> +    platforms = platforms.unix;
> +  } // attrs.meta or { };

```suggestion
      meta.description or "Super Mario 64 port based off of decompilation" + "\n" + ''
        Note that you must supply a baserom yourself to extract assets from.
        If you are not using an US baserom, you must overwrite the "region" attribute with either "eu" or "jp".
        If you would like to use patches sm64ex distributes as makeflags, add them to the "compileFlags" attribute.
      '';
    mainProgram = "sm64ex";
    license = licenses.unfree;
    maintainers = with maintainers; [ ivar ];
    platforms = platforms.unix;
  } // meta;
```
