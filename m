From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: add size option to /run/wrappers
Date: Mon, 01 Aug 2022 12:21:31 +0000
Message-ID: <184368.rc934465745@nixpkgs.nixlore.dev>
In-Reply-To: <184368.patch.82640adbf00f@nixpkgs.nixlore.dev>
References: <184368@nixpkgs.nixlore.dev> <184368.patch.82640adbf00f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184368#discussion_r934465745
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -188,6 +188,16 @@ in
> [...]
>  
> +    security.wrapperDirSize = lib.mkOption {
> +      default = "50%";
> +      example = "10G";
> +      type = lib.types.str;
> +      description = ''
> +        Size limit for the /run/wrappers tmpfs. Look at mount(8), tmpfs size option,
> +        for the accepted syntax. WARNING: don't set to less than 1GB.


```
Filesystem      Size  Used Avail Use% Mounted on
tmpfs            16G  480K   16G   1% /run/wrappers

```

1GB seems like a lot. I would assume that something like 64MB is more than enough: starting with 480K, times two for `nixos-rebuild switch` (I suppose?) and an extra almost two orders of magnitude for someone's crazy use case. What am I missing?
