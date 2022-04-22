From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] release.nix: build Musl native bootstrap tools
Date: Fri, 22 Apr 2022 15:57:06 +0000
Message-ID: <169793.rc856369832@nixpkgs.nixlore.dev>
In-Reply-To: <169793.patch.4ad3bba84513@nixpkgs.nixlore.dev>
References: <169793@nixpkgs.nixlore.dev> <169793.patch.4ad3bba84513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169793#discussion_r856369832
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -24,6 +25,8 @@ with import ./release-lib.nix { inherit supportedSystems scrubJobs nixpkgsArgs;
>  let
>  
>    systemsWithAnySupport = supportedSystems ++ limitedSupportedSystems;
> +  platformsWithAnySupport = map lib.systems.elaborate

Maybe name this relating to bootstrap tools since it's the only place this is used.
