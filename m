From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix default pager environment
Date: Thu, 30 Sep 2021 02:38:49 +0000
Message-ID: <128916.rc719014425@nixpkgs.nixlore.dev>
In-Reply-To: <128916.rc663989291@nixpkgs.nixlore.dev>
References: <128916@nixpkgs.nixlore.dev> <128916.rc663989291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128916#discussion_r719014425
X-GitHub-Login: jerith666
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

https://github.com/NixOS/nixpkgs/pull/139988 is what I arrived at, FYI.
