From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs: Propagate overriden scope to emacs package in set
Date: Mon, 09 Aug 2021 01:10:28 +0000
Message-ID: <132674.rc684859053@nixpkgs.nixlore.dev>
In-Reply-To: <132674.patch.9bd54f586e16@nixpkgs.nixlore.dev>
References: <132674@nixpkgs.nixlore.dev> <132674.patch.9bd54f586e16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132674#discussion_r684859053
X-GitHub-Login: berbiche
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

``` nix
old.passthru or {} //
```

This commit seems to have broken my nix-doom-emacs setup.
The patch above "fixes" the issue.
