From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init harec and hare
Date: Wed, 27 Apr 2022 13:53:30 +0000
Message-ID: <170569.rc859829800@nixpkgs.nixlore.dev>
In-Reply-To: <170569.patch.8fa94a95d013@nixpkgs.nixlore.dev>
References: <170569@nixpkgs.nixlore.dev> <170569.patch.8fa94a95d013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170569#discussion_r859829800
X-GitHub-Login: alyssais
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

At least `scdoc` and `makeWrapper` look to me like they should be native build inputs.  Try cross-compiling or setting `strictDeps = true;` (good practice anyway) to check.
