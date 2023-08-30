From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: fix build due to brick-1.9
Date: Wed, 30 Aug 2023 10:37:52 +0000
Message-ID: <251919.rc1310063043@nixpkgs.nixlore.dev>
In-Reply-To: <251919.rc1309977217@nixpkgs.nixlore.dev>
References: <251919@nixpkgs.nixlore.dev> <251919.rc1309977217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251919#discussion_r1310063043
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/echidna/default.nix b/pkgs/tools/security/echidna/default.nix
> @@ -34,6 +34,9 @@ in mkDerivation rec {
>      sha256 = "sha256-5d9ttPR3rRHywBeLM85EGCEZLNZNZzOAhIN6AJToJyI=";
>    };
>  
> +  # Note: pending PR https://github.com/crytic/echidna/pull/1096
> +  patches = [ ./brick-1.9.patch ];

Ah, so https://github.com/crytic/echidna/pull/1096 is the upstream patch, right?  You should be able to pull specific commits/files from a GitHub PR using `fetchpatch`.

Take a look in `pkgs/development/haskell-modules/configuration-*.nix`, there should be various uses of `fetchpatch` for pulling patches from specific commits/files from GitHub PRs.
