From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeroad: fix build
Date: Tue, 12 Jan 2021 21:03:52 +0000
Message-ID: <109177.rc556093357@nixpkgs.nixlore.dev>
In-Reply-To: <109177.patch.e679d9c9ad5a@nixpkgs.nixlore.dev>
References: <109177@nixpkgs.nixlore.dev> <109177.patch.e679d9c9ad5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109177#discussion_r556093357
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
> @@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  postPatch = ''
> +     sed -e 's|ENSURE|//ENSURE|g' -i source/lib/sysdep/arch/x86_x64/cache.cpp

I will replace this with a rebased upstream patch in a bit.
