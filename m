From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Wed, 12 Apr 2023 12:37:43 +0000
Message-ID: <225191.rc1164073680@nixpkgs.nixlore.dev>
In-Reply-To: <225191.rc1163849402@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev> <225191.rc1163849402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#discussion_r1164073680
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

I tried this there too originally, the `version` is easily moved up and I'll add that in. On the other hand `src` is quite a pain. I'm not sure how I'd avoid repeating the alire-project releases url for each version and architecture, it doesn't seem to end up being cleaner at all for `src`.
