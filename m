From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: inline forAllSystems
Date: Tue, 13 Sep 2022 12:38:17 +0000
Message-ID: <190527.rc969570502@nixpkgs.nixlore.dev>
In-Reply-To: <190527.rc967292102@nixpkgs.nixlore.dev>
References: <190527@nixpkgs.nixlore.dev> <190527.rc967292102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190527#discussion_r969570502
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -10,9 +10,6 @@
>        };
>  
>        lib = import ./lib;
> -
> -      forAllSystems = f: lib.genAttrs lib.systems.flakeExposed (system: f system);

The point is that `forAllSystems` will get re-used on other attributes by users that copy this repo.
