From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: refactor and simplification
Date: Fri, 19 Feb 2021 19:20:23 +0000
Message-ID: <113713.rc579420839@nixpkgs.nixlore.dev>
In-Reply-To: <113713.patch.9d8ac3862159@nixpkgs.nixlore.dev>
References: <113713@nixpkgs.nixlore.dev> <113713.patch.9d8ac3862159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113713#discussion_r579420839
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
> @@ -6,38 +6,33 @@
> [...]
> +      fusePackages
> +      sourceHanPackages
> +      atomPackages
> +      steamPackages
> +      ut2004Packages
> +      zeroadPackages
> +    ;
> +      # inherit (emacs) pkgs;

Found the error, this results in `pkgs = emacs.pkgs`, so I'm actually setting overriding `pkgs` with `emacs.pkgs`

Whoops.

This will require some more thought but feel free to steal the idea.
