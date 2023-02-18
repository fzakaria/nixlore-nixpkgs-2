From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam-small: init
Date: Sat, 18 Feb 2023 15:13:05 +0000
Message-ID: <216972.rc1111048269@nixpkgs.nixlore.dev>
In-Reply-To: <216972.patch.a62d44469793@nixpkgs.nixlore.dev>
References: <216972@nixpkgs.nixlore.dev> <216972.patch.a62d44469793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216972#discussion_r1111048269
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -1,46 +1,37 @@
> [...]
> -, runtimeOnly ? false
> -, runtimeShell
> -, stdenv
> -
> -# DEPRECATED
> -, withJava ? config.steam.java or false
> -, withPrimus ? config.steam.primus or false
> +, noGameSpecificLibraries ? false # exclude game specific libraries

Maybe rename this to `withGameSpecificLibraries` or something like that to avoid the awkward "not noGameSpecificLibraries" check later?
