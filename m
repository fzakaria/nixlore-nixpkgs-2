From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hedgedoc: fix editor crashing
Date: Tue, 01 Nov 2022 11:04:37 +0000
Message-ID: <182643.rc1010316238@nixpkgs.nixlore.dev>
In-Reply-To: <182643.rc928256120@nixpkgs.nixlore.dev>
References: <182643@nixpkgs.nixlore.dev> <182643.rc928256120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182643#discussion_r1010316238
X-GitHub-Login: SuperSandro2000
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

Not sure how we build those in nixpkgs. How about adding a boolean variable wether to run scripts?
