From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraria-server: add dependency
Date: Thu, 18 May 2023 11:02:29 +0000
Message-ID: <232591.rc1197686769@nixpkgs.nixlore.dev>
In-Reply-To: <232591.patch.52038c0d019c@nixpkgs.nixlore.dev>
References: <232591@nixpkgs.nixlore.dev> <232591.patch.52038c0d019c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232591#discussion_r1197686769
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

This is a runtime dependency, so it should go in `buildInputs`.
