From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] darwin.apple_sdk: remove print-reexports
Date: Wed, 20 Jul 2022 06:26:35 +0000
Message-ID: <182094.rc925219878@nixpkgs.nixlore.dev>
In-Reply-To: <182094.rc924687655@nixpkgs.nixlore.dev>
References: <182094@nixpkgs.nixlore.dev> <182094.rc924687655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182094#discussion_r925219878
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -300,12 +295,6 @@ rec {
> [...]
>              substituteInPlace $out/lib/libSystem.B.tbd --replace /usr/lib/system $out/lib/system
>  
> -            ln -s libSystem.B.tbd $out/lib/libSystem.tbd
> -
> -            for name in c dbm dl info m mx poll proc pthread rpcsvc util gcc_s.10.4 gcc_s.10.5; do
> -              ln -s libSystem.tbd $out/lib/lib$name.tbd
> -            done
> -

It's a consequence of updating the darwin stubs to include https://github.com/NixOS/darwin-stubs/pull/5. I'm not yet sure this is correct.
