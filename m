From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Wed, 23 Jun 2021 20:33:23 +0000
Message-ID: <126777.rc657441321@nixpkgs.nixlore.dev>
In-Reply-To: <126777.patch.7336ba3631f3@nixpkgs.nixlore.dev>
References: <126777@nixpkgs.nixlore.dev> <126777.patch.7336ba3631f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777#discussion_r657441321
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -59,5 +59,20 @@ in
>      # Disable YAMA by default to allow easy debugging.
>      boot.kernel.sysctl."kernel.yama.ptrace_scope" = mkDefault 0;
>  
> +    # Dynamic since kernel v5.12
> +    # https://github.com/torvalds/linux/commit/ac7b79fd190b02e7151bc7d2b9da692f537657f3
> +    # From version 5.12 inotify watches count against a RAM resource limit, so kernel
> +    # mainatainers (see commit) suggest to increase this limit to the maximum

```suggestion
    # maintainers (see commit) suggest to increase this limit to the maximum
```
