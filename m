From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Prevent `self-deploy` infinite reboot loop
Date: Wed, 14 Dec 2022 18:46:58 +0000
Message-ID: <206096.rc1048842329@nixpkgs.nixlore.dev>
In-Reply-To: <206096.patch.c7f1bf41cdf1@nixpkgs.nixlore.dev>
References: <206096@nixpkgs.nixlore.dev> <206096.patch.c7f1bf41cdf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206096#discussion_r1048842329
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/self-deploy.nix b/nixos/modules/services/system/self-deploy.nix
> @@ -150,14 +150,14 @@ in
>            git init ${repositoryDirectory}
>          fi
>  
> -        ${gitWithRepo} fetch ${lib.escapeShellArg cfg.repository} ${lib.escapeShellArg cfg.branch}
> +        ${gitWithRepo} fetch ${cfg.repository} ${lib.escapeShellArg cfg.branch}

This line doesn't seem necessary to fix the boot loop problem. Escaping seems like a good thing.
