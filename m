From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux: make sure all config options have the same value
Date: Sat, 12 Dec 2020 22:24:22 +0000
Message-ID: <90065.rc541792377@nixpkgs.nixlore.dev>
In-Reply-To: <90065.patch.d81067f3f3c1@nixpkgs.nixlore.dev>
References: <90065@nixpkgs.nixlore.dev> <90065.patch.d81067f3f3c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90065#discussion_r541792377
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -188,11 +188,12 @@ let
> [...]
>        # needed for ss
> -      INET_DIAG         = module;
> -      INET_TCP_DIAG     = module;
> -      INET_UDP_DIAG     = module;
> -      INET_RAW_DIAG     = whenAtLeast "4.14" module;
> -      INET_DIAG_DESTROY = whenAtLeast "4.9" yes;
> +      # Use a lower priority to allow these options to be overridden in hardened/config.nix
> +      INET_DIAG         = mkOverride 1100 module;

I'd prefer `mkDefault` here.
