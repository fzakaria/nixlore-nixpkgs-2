From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: refactor and simplification
Date: Sun, 21 Feb 2021 19:37:51 +0000
Message-ID: <113713.rc579854634@nixpkgs.nixlore.dev>
In-Reply-To: <113713.rc579420839@nixpkgs.nixlore.dev>
References: <113713@nixpkgs.nixlore.dev> <113713.rc579420839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113713#discussion_r579854634
X-GitHub-Login: adisbladis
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

Instead of using `inherit` we could simply say:
`emacs26.pkgs = recurseIntoAttrs emacs26.pkgs`

It looks a bit silly but I think it works and expands to the kind of structure you'd expect.
I haven't tested this though.
