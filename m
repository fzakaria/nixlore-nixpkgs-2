From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Wed, 16 Jun 2021 15:18:51 +0000
Message-ID: <126777.rc652794140@nixpkgs.nixlore.dev>
In-Reply-To: <126777.patch.7336ba3631f3@nixpkgs.nixlore.dev>
References: <126777@nixpkgs.nixlore.dev> <126777.patch.7336ba3631f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777#discussion_r652794140
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -59,5 +59,19 @@ in
> [...]
> +      else mkDefault 8192; # instead of 128
> +
> +    # Dynamic since kernel v5.11
> +    # https://github.com/torvalds/linux/commit/92890123749bafc317bbfacbe0a62ce08d78efb7
> +    boot.kernel.sysctl."fs.inotify.max_user_watches" =
> +      mkIf
> +        (config.boot.kernelPackages.kernel.kernelAtLeast "5.11")
> +        (mkDefault 1048576); # instead of 8192

Maybe I'm misunderstanding, but isn't this one round the wrong way?

I think this is saying "if the kernel is 5.11 or later, set fs.inotify.max_user_watches to 1048576".  But newer kernels have sensible defaults, so shouldn't we be setting the default for kernels _older_ than 5.11?
