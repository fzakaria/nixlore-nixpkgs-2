From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: fix R packages
Date: Fri, 20 Aug 2021 11:18:18 +0000
Message-ID: <128735.rc692868246@nixpkgs.nixlore.dev>
In-Reply-To: <128735.patch.174c5e166e2e@nixpkgs.nixlore.dev>
References: <128735@nixpkgs.nixlore.dev> <128735.patch.174c5e166e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128735#discussion_r692868246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -948,6 +953,18 @@ let
> [...]
> +        export R_CACHE_ROOTPATH=$TMP
> +      '';
> +    });
> +
> +    lpsymphony = old.lpsymphony.overrideDerivation (attrs: {
> +      preConfigure = ''
> +        patchShebangs configure
> +        '';

```suggestion
        patchShebangs configure
      '';
```
