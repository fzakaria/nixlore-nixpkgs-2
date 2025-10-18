From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: add size option to /run/wrappers
Date: Sat, 18 Oct 2025 04:09:33 +0000
Message-ID: <184368.rc2441563200@nixpkgs.nixlore.dev>
In-Reply-To: <184368.rc934465745@nixpkgs.nixlore.dev>
References: <184368@nixpkgs.nixlore.dev> <184368.rc934465745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184368#discussion_r2441563200
X-GitHub-Login: boomshroom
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

I'd assume the warning only applies to devices that have more than 64M of memory? It seems a bit silly to allocate _all_ of your memory _or more_ when the system wouldn't be able to handle said "crazy use case" anyways. (There are devices that run Linux with only 64M of memory, namely the Milk-V Duo.)
