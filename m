From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Thu, 19 May 2022 05:24:05 +0000
Message-ID: <161098.rc876604727@nixpkgs.nixlore.dev>
In-Reply-To: <161098.rc876557725@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.rc876557725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r876604727
X-GitHub-Login: ghost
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

I have tested this predicate.

Note that this predicate assumes that `str` is removed from the list of allowable `sourceProvenance` values, as @aforemny suggested [here](https://github.com/NixOS/nixpkgs/pull/161098#discussion_r873620145).  If that suggestion is not incorporated then this will not work.
