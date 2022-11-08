From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: inline forAllSystems
Date: Tue, 08 Nov 2022 08:04:48 +0000
Message-ID: <190527.rc1016260045@nixpkgs.nixlore.dev>
In-Reply-To: <190527.rc967292102@nixpkgs.nixlore.dev>
References: <190527@nixpkgs.nixlore.dev> <190527.rc967292102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190527#discussion_r1016260045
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

Both can be true. People are going to look at the nixpkgs flake.nix for inspiration so there is some utility to naming the function. It helps explain what `lib.genAttrs lib.systems.flakeExposed` actually does and lets them copy-paste the example and replace `lib.systems.flakeExposed` with their own list of systems.
