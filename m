From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init harec and hare
Date: Thu, 28 Apr 2022 14:34:36 +0000
Message-ID: <170569.rc860968522@nixpkgs.nixlore.dev>
In-Reply-To: <170569.rc859829800@nixpkgs.nixlore.dev>
References: <170569@nixpkgs.nixlore.dev> <170569.rc859829800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170569#discussion_r860968522
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hare/hare.nix b/pkgs/development/compilers/hare/hare.nix
> @@ -0,0 +1,46 @@
> [...]
> +        -i config.mk
> +  '';
> +
> +  # Default cache location is user home, not writeable at Nix build time.
> +  preBuild = ''
> +    export HARECACHE="$NIX_BUILD_TOP"
> +  '';
> +  buildInputs = [ qbe harec scdoc makeWrapper ];

Good point, I always seem to forget `strictDeps = true;`. I think it should be:

```
strictDeps = true;
buildInputs = [ makeWrapper ];
nativeBuildInputs = [ harec scdoc qbe ];
```

But cross-compilation is not my forte. '^^
