From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Sun, 20 Jun 2021 04:49:21 +0000
Message-ID: <126777.rc654876102@nixpkgs.nixlore.dev>
In-Reply-To: <126777.rc652794140@nixpkgs.nixlore.dev>
References: <126777@nixpkgs.nixlore.dev> <126777.rc652794140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777#discussion_r654876102
X-GitHub-Login: blaggacao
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

The default should apply for any `kernelVersion < 5.11`. That would be `kernelYounger`, if that existed.

The suggestions about `versionOlder` / `kernelOlder`do confuse me. How are the to be parsed (in plain English)?

`set (all versions) - set (kernelVersion < 5.11) == ! (set (kernelVerion >= 5.11))` or `NOT kernelVersionAtLEast 5.11`

Q.E.D. &mdash; or what am I missing?
