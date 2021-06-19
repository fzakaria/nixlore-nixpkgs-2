From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: hardcode jdk paths and use latest jdk by default
Date: Sat, 19 Jun 2021 16:03:20 +0000
Message-ID: <127456.rc654812281@nixpkgs.nixlore.dev>
In-Reply-To: <127456.rc654811055@nixpkgs.nixlore.dev>
References: <127456@nixpkgs.nixlore.dev> <127456.rc654811055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127456#discussion_r654812281
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
> @@ -14,7 +13,13 @@ in mkDerivation rec {
>      fetchSubmodules = true;
>    };
>    nativeBuildInputs = [ cmake file makeWrapper ];
> -  buildInputs = [ qtbase jdk zlib ];
> +  buildInputs = [ qtbase jdk8 zlib ];
> +
> +  postPatch = ''

`jre16` should be backwards compatible with `jre8`, so you should only need `jre16`. I'm assuming you're not using `jdk16` to build though since multimc fails to build with it?
