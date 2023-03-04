From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: add includeBuildDependencies option
Date: Sat, 04 Mar 2023 01:28:12 +0000
Message-ID: <195511.rc1125198329@nixpkgs.nixlore.dev>
In-Reply-To: <195511.rc995121579@nixpkgs.nixlore.dev>
References: <195511@nixpkgs.nixlore.dev> <195511.rc995121579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195511#discussion_r1125198329
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -353,7 +376,7 @@ in
>              "$out/configuration.nix"
>          '';
>  
> -    system.build.toplevel = system;
> +    system.build.toplevel = if config.system.includeBuildDependencies then systemWithBuildDeps else system;

Fixed this, that's a much more elegant approach. Thanks!
