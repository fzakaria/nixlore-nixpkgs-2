From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraria-server: add dependency
Date: Thu, 18 May 2023 11:09:31 +0000
Message-ID: <232591.rc1197692209@nixpkgs.nixlore.dev>
In-Reply-To: <232591.rc1197686769@nixpkgs.nixlore.dev>
References: <232591@nixpkgs.nixlore.dev> <232591.rc1197686769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232591#discussion_r1197692209
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/terraria-server/default.nix b/pkgs/games/terraria-server/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    buildInputs = [ file ];
> -  nativeBuildInputs = [ autoPatchelfHook unzip ];
> +  nativeBuildInputs = [ autoPatchelfHook stdenv.cc.cc.libgcc unzip ];

Also it seems like we don't need `file`, only `zlib`.
