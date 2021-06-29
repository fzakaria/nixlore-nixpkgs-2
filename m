From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zsh: fix nixUnstable completions
Date: Tue, 29 Jun 2021 20:32:06 +0000
Message-ID: <128649.rc660943146@nixpkgs.nixlore.dev>
In-Reply-To: <128649.rc660910211@nixpkgs.nixlore.dev>
References: <128649@nixpkgs.nixlore.dev> <128649.rc660910211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128649#discussion_r660943146
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
> @@ -279,7 +279,7 @@ in
>      environment.etc.zinputrc.source = ./zinputrc;
>  
>      environment.systemPackages = [ pkgs.zsh ]
> -      ++ optional cfg.enableCompletion pkgs.nix-zsh-completions;
> +      ++ optional (cfg.enableCompletion && ! lib.versionAtLeast (lib.getVersion config.nix.package) "2.4pre") pkgs.nix-zsh-completions;

I added a commit with a pass of nixpkgs-fmt on the module.
