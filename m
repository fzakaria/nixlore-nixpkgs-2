From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: use buildNpmPackage
Date: Wed, 26 Jul 2023 11:08:05 +0000
Message-ID: <243664.rc1274799492@nixpkgs.nixlore.dev>
In-Reply-To: <243664.rc1274690570@nixpkgs.nixlore.dev>
References: <243664@nixpkgs.nixlore.dev> <243664.rc1274690570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243664#discussion_r1274799492
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
> @@ -1,17 +1,41 @@
> [...]
> -    '';
> -    src = fetchFromGitHub {
> -      inherit (sourceInfo) owner repo rev sha256;
> -    };
> -    bypassCache = true;
> -    reconstructLock = true;
> -    passthru.tests.test = callPackage ./test.nix { };
> -    meta.maintainers = with lib.maintainers; [ roberth ];

I won't be an _active_ maintainer of this package, as I don't really do much js packaging.
I'm not a fan of complex fixed output derivations, but I can see that it may solve a problem as a stop gap until RFC 92 is implemented and adopted, which will take a while.
So I won't spend much time on this package, but I can answer questions, ask contributors for tests and hit merge.
