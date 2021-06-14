From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Mon, 14 Jun 2021 01:08:00 +0000
Message-ID: <126777.rc650603418@nixpkgs.nixlore.dev>
In-Reply-To: <126777.rc650564196@nixpkgs.nixlore.dev>
References: <126777@nixpkgs.nixlore.dev> <126777.rc650564196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777#discussion_r650603418
X-GitHub-Login: nh2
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

> (#36214) — which we pretend fixing

I don't quite understand what you mean -- but I think the anser to @alyssais's question is that the newer kernels mentioned in https://github.com/NixOS/nixpkgs/issues/36214#issuecomment-860249879 only set a dynamic kernel for `max_user_watches`, while this is `max_user_instances`, which is not dynamic.

That is, from the commit linked above:

> With inotify instances charged to memcg, the admin can simply set max_user_instances to INT_MAX and let the memcg limits of the jobs limit their inotify instances.

In other words, for `max_user_instances`, the linked commit instructs us to set the value to `INT_MAX` on newer kernels to be able to benefit from the automatic sizing (so that it isn't capped).

Does that answer your question @alyssais?
