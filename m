From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Thu, 19 May 2022 08:18:15 +0000
Message-ID: <161098.rc876751767@nixpkgs.nixlore.dev>
In-Reply-To: <161098.rc873634776@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.rc873634776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r876751767
X-GitHub-Login: aforemny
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

Thanks @a-m-joseph, that is what I am looking for/ is the example that I rather see included here as I imagine it being more helpful to anyone looking there.

I agree that it does not read nicely, but adding helper functions that help with that (and possibly also the license case) can be done in a separate PR after.
