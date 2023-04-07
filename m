From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dante: disable getaddrinfo() checks if cross
Date: Fri, 07 Apr 2023 06:12:01 +0000
Message-ID: <224929.rc1160462680@nixpkgs.nixlore.dev>
In-Reply-To: <224929.rc1160416610@nixpkgs.nixlore.dev>
References: <224929@nixpkgs.nixlore.dev> <224929.rc1160416610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224929#discussion_r1160462680
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dante/default.nix b/pkgs/servers/dante/default.nix
> @@ -10,7 +15,7 @@ stdenv.mkDerivation rec {
>      sha256 = "0pbahkj43rx7rmv2x40mf5p3g3x9d6i2sz7pzglarf54w5ghd2j1";
>    };
>  
> -  nativeBuildInputs = lib.optional stdenv.hostPlatform.isMips64 autoreconfHook;
> +  nativeBuildInputs = [ autoreconfHook gnugrep gawk ];

Yep, you're right.   74dc0681466c74aab517b706c2dfa10ec54d2e13
