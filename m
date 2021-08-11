From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs: Propagate overriden scope to emacs package in set
Date: Wed, 11 Aug 2021 12:31:46 +0000
Message-ID: <132674.rc686784672@nixpkgs.nixlore.dev>
In-Reply-To: <132674.rc684859053@nixpkgs.nixlore.dev>
References: <132674@nixpkgs.nixlore.dev> <132674.rc684859053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132674#discussion_r686784672
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
> @@ -71,7 +76,12 @@ in makeScope pkgs'.newScope (self: makeOverridable ({
> [...]
>    // {
>  
> -    inherit emacs;
> +    # Propagate overriden scope
> +    emacs = emacs'.overrideAttrs(old: {
> +      passthru = old.passthru // {
> +        pkgs = dontRecurseIntoAttrs self;
> +      };

It doesn't break the overlay, at least not generally speaking.
Probably for doom which uses this code, but that's already fixed by now.
