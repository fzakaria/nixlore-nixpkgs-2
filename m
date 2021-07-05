From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix default pager environment
Date: Mon, 05 Jul 2021 14:53:04 +0000
Message-ID: <128916.rc663989291@nixpkgs.nixlore.dev>
In-Reply-To: <128916.patch.0e7b4e60a846@nixpkgs.nixlore.dev>
References: <128916@nixpkgs.nixlore.dev> <128916.patch.0e7b4e60a846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128916#discussion_r663989291
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/environment.nix b/nixos/modules/programs/environment.nix
> @@ -18,7 +18,8 @@ in
>  
>      environment.variables =
>        { NIXPKGS_CONFIG = "/etc/nix/nixpkgs-config.nix";
> -        PAGER = mkDefault "less -R";
> +        PAGER = mkDefault "less";
> +        LESS = mkDefault "-R";

What is the effect of the new `LESS` environment variable on configurations that override `PAGER` to `less` with no options or other options?
