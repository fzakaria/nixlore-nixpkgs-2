From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby-modules/bundler-env: Replace makeWrapper with makeBinaryWrapper to make bundled ruby apps work on macOS
Date: Tue, 08 Mar 2022 17:06:24 +0000
Message-ID: <161298.rc821880158@nixpkgs.nixlore.dev>
In-Reply-To: <161298.rc821829131@nixpkgs.nixlore.dev>
References: <161298@nixpkgs.nixlore.dev> <161298.rc821829131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161298#discussion_r821880158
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

> Good point but that also means that we can't use the wrapper for everything yet.

Yeah, but nobody is saying that we are going to switch everything to use this wrapper right now.

> Also this PR rebuilds more things than cewl.

The PR title is incorrectly but the commit message is correct(-ish).
