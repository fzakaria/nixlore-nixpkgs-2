From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: fix editor crashing
Date: Mon, 31 Oct 2022 08:51:17 +0000
Message-ID: <182643.rc1009163046@nixpkgs.nixlore.dev>
In-Reply-To: <182643.rc928256120@nixpkgs.nixlore.dev>
References: <182643@nixpkgs.nixlore.dev> <182643.rc928256120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182643#discussion_r1009163046
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -69,7 +69,7 @@ in rec {
>      yarnLock,
>      yarnNix ? mkYarnNix { inherit yarnLock; },
>      offlineCache ? importOfflineCache yarnNix,
> -    yarnFlags ? defaultYarnFlags,
> +    yarnFlags ? [ ],

We use this in our internal project to remove the `--ignore-scripts` flag when we need to build native extensions for a module. As it is now, it doesn't seem possible to unset any of the default flags so our use case is broken (what's more it's been backported to nixos-22.05).
