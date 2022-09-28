From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdsh: Fix building on aarch64-darwin
Date: Wed, 28 Sep 2022 21:07:40 +0000
Message-ID: <193232.rc982863137@nixpkgs.nixlore.dev>
In-Reply-To: <193232.patch.749fb432008e@nixpkgs.nixlore.dev>
References: <193232@nixpkgs.nixlore.dev> <193232.patch.749fb432008e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193232#discussion_r982863137
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pdsh/default.nix b/pkgs/tools/networking/pdsh/default.nix
> @@ -9,9 +9,14 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  buildInputs = [ perl readline ssh ]
> +  buildInputs = [ perl readline ssh autoreconfHook ]
>      ++ (lib.optional slurmSupport slurm);
>  
> +  # Do not use git to derive a version.
> +  prePatch = ''

```suggestion
  postPatch = ''
```
