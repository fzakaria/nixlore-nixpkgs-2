From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Tue, 03 Oct 2023 20:49:45 +0000
Message-ID: <251527.rc1344723335@nixpkgs.nixlore.dev>
In-Reply-To: <251527.patch.16ef368cfbf7@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev> <251527.patch.16ef368cfbf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#discussion_r1344723335
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -121,27 +122,30 @@ buildGoModule rec {
> [...]
> +        done
>        done
> -    done
> -  '';
> +    '';
>  
>    checkPhase = lib.optionalString (tinygoTests != [ ] && tinygoTests != null) ''
>      make ''${tinygoTests[@]} XTENSA=0 ${lib.optionalString stdenv.isDarwin "AVR=0"}

This flag has become useless in v0.30.0 and can be removed (AVR should now compile on all platforms).

```suggestion
    make ''${tinygoTests[@]} XTENSA=0
```
