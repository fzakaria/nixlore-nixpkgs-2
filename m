From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Mon, 14 Jun 2021 01:36:36 +0000
Message-ID: <126777.rc650608306@nixpkgs.nixlore.dev>
In-Reply-To: <126777.rc650564196@nixpkgs.nixlore.dev>
References: <126777@nixpkgs.nixlore.dev> <126777.rc650564196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777#discussion_r650608306
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -59,5 +59,19 @@ in
> [...]
>      boot.kernel.sysctl."kernel.yama.ptrace_scope" = mkDefault 0;
>  
> +    # Dynamic since kernel v5.12
> +    # https://github.com/torvalds/linux/commit/ac7b79fd190b02e7151bc7d2b9da692f537657f3
> +    boot.kernel.sysctl."fs.inotify.max_user_instances" =
> +      if lib.versionAtLeast config.boot.kernelPackages.kernel.version "5.12"
> +      then mkDefault 2147483647 # INT_MAX, dynamically limited based on available memory
> +      else mkDefault 8192; # instead of 128

... and in the case of older kernels, `128` might still not be enough for some use cases, so we default to `8192`, which does not come with a penalty unless those many instances are actually spawned (for reasons) on the system.
