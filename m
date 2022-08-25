From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11: Source startup files for various shells
Date: Thu, 25 Aug 2022 20:57:09 +0000
Message-ID: <187620.rc955417535@nixpkgs.nixlore.dev>
In-Reply-To: <187620.patch.a85dfbaaf116@nixpkgs.nixlore.dev>
References: <187620@nixpkgs.nixlore.dev> <187620.patch.a85dfbaaf116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187620#discussion_r955417535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -30,22 +30,69 @@ let
> [...]
> +          [ -f $zdir/zlogin ] && . $zdir/zlogin
> +          [ -f $zhome/.zlogin ] && . $zhome/.zlogin
> +          emulate -R sh
> +          ;;
> +        */csh|*/tcsh)
> +          # [t]cshrc is always sourced automatically.
> +          # Note that sourcing csh.login after .cshrc is non-standard.
> +          xsess_tmp=`mktemp /tmp/xsess-env-XXXXXX`

```suggestion
          xsess_tmp=$(mktemp /tmp/xsess-env-XXXXXX)
```
