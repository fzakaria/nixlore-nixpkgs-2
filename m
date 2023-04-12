From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Wed, 12 Apr 2023 12:58:00 +0000
Message-ID: <225191.rc1164099586@nixpkgs.nixlore.dev>
In-Reply-To: <225191.rc1163849402@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev> <225191.rc1163849402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#discussion_r1164099586
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
> @@ -38,15 +47,24 @@ let
> [...]
> +      fetchurl {
> +        inherit url hash;
> +      }
> +    else
> +      fetchzip {
> +        url = "https://github.com/alire-project/GNAT-FSF-builds/releases/download/gnat-${version}/gnat-${stdenv.hostPlatform.system}-${version}.tar.gz";
> +        inherit hash;
> +      };

Actually that doesn't work either, not sure why. When I tried building with cb798bcae40 nix-build errored with:
```
nix-build -A gnat-bootstrap4
error: undefined variable 'gccVersion'

       at /home/manny/cloned/github.com/NixOS/nixpkgs/pkgs/development/compilers/gnat-bootstrap/default.nix:23:20:

           22|       alireRevision = "4";
           23|       version = "${gccVersion}-${alireRevision}";
             |                    ^
           24|     } // {
```

So going to go back.
