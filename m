From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: fix build due to brick-1.9
Date: Wed, 30 Aug 2023 12:08:52 +0000
Message-ID: <251919.rc1310170002@nixpkgs.nixlore.dev>
In-Reply-To: <251919.rc1309977217@nixpkgs.nixlore.dev>
References: <251919@nixpkgs.nixlore.dev> <251919.rc1309977217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251919#discussion_r1310170002
X-GitHub-Login: hellwolf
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

Done re using fetchpatch, thanks!

Re `haskell-updates`, I would like to contend that. Some "leaf" packages are not published to the hackage, and simply using the hackages to download dependencies. I would like these packages to continue to be tested against the master instead.
