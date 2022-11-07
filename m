From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod,fix: nixpkgs - if pkgs option is defined, pass on its config
Date: Mon, 07 Nov 2022 02:09:53 +0000
Message-ID: <199926.rc1014948534@nixpkgs.nixlore.dev>
In-Reply-To: <199926.patch.e24759730099@nixpkgs.nixlore.dev>
References: <199926@nixpkgs.nixlore.dev> <199926.patch.e24759730099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199926#discussion_r1014948534
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -345,6 +348,11 @@ in
>        pkgs = finalPkgs.__splicedPackages;
>      };
>  
> +    # pass along the pkgs.config, if pkgs is defined
> +    # don't set as defaults so that it is merged with
> +    # other values set by the module system
> +    nixpkgs.config = configIfPkgsDefined;

Why not

```suggestion
    nixpkgs.config = if opt.pkgs.isDefined then cfg.pkgs.config else {};
```

directly?
