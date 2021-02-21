From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: refactor and simplification
Date: Sun, 21 Feb 2021 21:07:56 +0000
Message-ID: <113713.rc579866022@nixpkgs.nixlore.dev>
In-Reply-To: <113713.rc579420839@nixpkgs.nixlore.dev>
References: <113713@nixpkgs.nixlore.dev> <113713.rc579420839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113713#discussion_r579866022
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

Yeah, that's what I've been thinking too but I'm still looking for an even cleaner solution.  
Handling nested subsets separately like this would be good enough though.

I think we'd also need to set recurseIntoAttrs on emacs don't we? It wouldn't recurse int emacs to be able to get to the pkgs subset otherwise if I understand it correctly.
