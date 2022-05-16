From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Mon, 16 May 2022 11:53:07 +0000
Message-ID: <161098.rc873634776@nixpkgs.nixlore.dev>
In-Reply-To: <161098.patch.97bb4aaaa5f9@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.patch.97bb4aaaa5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r873634776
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

I would prefer an example here to allow some source type categorically, ie. `binaryFirmware`. I think that is the more sought after case, and the remediation message when evaluating a disallowed non-source package already contains instructions to do something similar to this.
