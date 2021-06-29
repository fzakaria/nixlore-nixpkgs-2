From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zsh: fix nixUnstable completions
Date: Tue, 29 Jun 2021 22:43:33 +0000
Message-ID: <128649.rc661011688@nixpkgs.nixlore.dev>
In-Reply-To: <128649.rc660987375@nixpkgs.nixlore.dev>
References: <128649@nixpkgs.nixlore.dev> <128649.rc660987375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128649#discussion_r661011688
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -279,14 +281,18 @@ in
>      environment.etc.zinputrc.source = ./zinputrc;
>  
>      environment.systemPackages = [ pkgs.zsh ]
> -      ++ optional cfg.enableCompletion pkgs.nix-zsh-completions;
> +      ++ optional
> +      (cfg.enableCompletion
> +        && ! lib.versionAtLeast (lib.getVersion config.nix.package) "2.4pre")

added in a force push
