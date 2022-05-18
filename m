From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Wed, 18 May 2022 22:17:35 +0000
Message-ID: <161098.rc876425831@nixpkgs.nixlore.dev>
In-Reply-To: <161098.rc873634776@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.rc873634776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r876425831
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -86,12 +89,41 @@ let
> [...]
> +
> +  # Alow granular checks to allow only some non-source-built packages
> +  # Example:
> +  # {pkgs, ...}:
> +  # {
> +  #   allowNonSource = false;
> +  #   allowNonSourcePredicate = (x: pkgs.lib.hasPrefix "pulumi" x.name);
> +  # }

That's quite an ugly thing to do for a mechanism based on the license-handling code because it would involve iterating through a list of source types and duplicating a bunch of logic. It hints at the idea of having a pluggable inner function to determine whether any specific source type should be considered allowed.

But last I checked it's equally ugly to use `allowNonFreePredicate` to categorically allow specific licenses, so if you're interested in fixing this, I'd suggest trying to fix both at the same time.

I'm just interested in having something that's No Worse Than the licenses interface.
