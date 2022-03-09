From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules/bundler-env: Replace makeWrapper with makeBinaryWrapper to make bundled ruby apps work on macOS
Date: Wed, 09 Mar 2022 13:31:21 +0000
Message-ID: <161298.rc822649948@nixpkgs.nixlore.dev>
In-Reply-To: <161298.rc821829131@nixpkgs.nixlore.dev>
References: <161298@nixpkgs.nixlore.dev> <161298.rc821829131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161298#discussion_r822649948
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
> @@ -118,7 +118,7 @@ let
>  
>        wrappedRuby = stdenv.mkDerivation {
>          name = "wrapped-ruby-${pname'}";
> -        nativeBuildInputs = [ makeWrapper ];
> +        nativeBuildInputs = [ makeBinaryWrapper ];

> The performance improvement would be around ~3ms.

Someone in a group that I participate confirmed those numbers on NixOS. A quick calculation here:

- 3ms * 1000 = 3s
- 3ms * 10000 = 30s
- 3ms * 100000 = 300s

I can definitively see some script calling a program multiple times in a loop hitting this number of calls, and eventually this becomes a very large overhead.

Yeah, maybe you could argue that a script calling a program this number of times is broken, and it should be converted to a program or etc, however I would argue that we should improve this if possible.
