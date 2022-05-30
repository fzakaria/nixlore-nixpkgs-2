From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta: fix comment
Date: Mon, 30 May 2022 20:34:51 +0000
Message-ID: <175517.rc885068567@nixpkgs.nixlore.dev>
In-Reply-To: <175517.patch.cc28b23822ec@nixpkgs.nixlore.dev>
References: <175517@nixpkgs.nixlore.dev> <175517.patch.cc28b23822ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175517#discussion_r885068567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -98,10 +98,10 @@ let
> [...]
>    # Allow granular checks to allow only some non-source-built packages
>    # Example:
> -  # {pkgs, ...}:
> +  # { lib, ... }:
>    # {
>    #   allowNonSource = false;
> -  #   allowNonSourcePredicate = with lib.lists; pkg: !(any (p: !p.isSource && p!=lib.sourceTypes.binaryFirmware) (toList pkg.meta.sourceProvenance));
> +  #   allowNonSourcePredicate = with lib.lists; pkg: !(any (p: !p.isSource && p != lib.sourceTypes.binaryFirmware) (toList pkg.meta.sourceProvenance));

```suggestion
  #   allowNonSourcePredicate = with pkgs.lib.lists; pkg: !(any (p: !p.isSource && p != lib.sourceTypes.binaryFirmware) (toList pkg.meta.sourceProvenance));
```
