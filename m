From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnixxml: fix build, enable tests, fix cross-compile
Date: Mon, 03 May 2021 15:36:33 +0000
Message-ID: <121533.rc625173811@nixpkgs.nixlore.dev>
In-Reply-To: <121533.rc625159092@nixpkgs.nixlore.dev>
References: <121533@nixpkgs.nixlore.dev> <121533.rc625159092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121533#discussion_r625173811
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnixxml/default.nix b/pkgs/development/libraries/libnixxml/default.nix
> @@ -11,17 +11,36 @@ stdenv.mkDerivation {
>      sha256 = "sha256-HKQnCkO1TDs1e0MDil0Roq4YRembqRHQvb7lK3GAftQ=";
>    };
>  
> -  preConfigure = ''
> +  postPatch = ''
>      ./bootstrap
> +
> +    # Remove test that fails to prevent test failure.

That's the main change, but I'm not sure if running the `bootstrap` script in postPatch is really the right location. Running it in preConfigure is the cause of the build failure since (I assume) the autoreconfHook runs before the preConfigure hook. Not running bootstrap first causes the readme to not be generated, which caused a fail during the autoreconfHook.

It got hidden due to the other changes, otherwise it'd be more obvious :(.
