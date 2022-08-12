From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security: add size option to /run/wrappers
Date: Fri, 12 Aug 2022 15:57:43 +0000
Message-ID: <184368.rc944605168@nixpkgs.nixlore.dev>
In-Reply-To: <184368.rc934465745@nixpkgs.nixlore.dev>
References: <184368@nixpkgs.nixlore.dev> <184368.rc934465745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184368#discussion_r944605168
X-GitHub-Login: DieracDelta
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

Agreed, 1GB is more than you'll ever need. I was being perhaps too cautious. +1 I'll reduce this warning to say 64MB, that seems like a quite reasonable estimate.
