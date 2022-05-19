From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] add mechanism for handling `meta.sourceProvenance` attributes
Date: Thu, 19 May 2022 03:14:19 +0000
Message-ID: <161098.rc876557725@nixpkgs.nixlore.dev>
In-Reply-To: <161098.patch.97bb4aaaa5f9@nixpkgs.nixlore.dev>
References: <161098@nixpkgs.nixlore.dev> <161098.patch.97bb4aaaa5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161098#discussion_r876557725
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

```suggestion
  #   allowNonSourcePredicate = with lib.lists; pkg: !(any (p: !p.isSource && p!=lib.sourceTypes.binaryFirmware) (toList pkg.meta.sourceProvenance));
  # }
```
