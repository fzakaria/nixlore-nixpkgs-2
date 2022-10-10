From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Mon, 10 Oct 2022 23:02:26 +0000
Message-ID: <186462.rc991690794@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.75fc8ae0f438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r991690794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-BigFile/default.nix b/pkgs/development/perl-modules/Bio-BigFile/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    };
> +    # Use the ENSEMBL instructions, with some changes from
> +    # https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/applications/science/biology/kent/default.nix#L70
> +    # We *cannot* use the package from nixpkgs (tests fails)
> +    buildPhase =
> +      ''
> +      export MACHTYPE=$(uname -m)
> +      export CFLAGS="-fPIC"

```suggestion
    buildPhase = ''
      export MACHTYPE=$(uname -m)
      export CFLAGS="-fPIC"
```
I am not sure if uname -m is pure.
