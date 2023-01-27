From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: run `make install` with -j$NIX_BUILD_CORES
Date: Fri, 27 Jan 2023 09:44:35 +0000
Message-ID: <212918.rc1088762058@nixpkgs.nixlore.dev>
In-Reply-To: <212918.patch.2268e0dc5782@nixpkgs.nixlore.dev>
References: <212918@nixpkgs.nixlore.dev> <212918.patch.2268e0dc5782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212918#discussion_r1088762058
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -154,6 +154,12 @@ let
>  
>      enableParallelBuilding = true;
>  
> +    # openssl3 runs `pod2man` as part of `make install`, which means that the
> +    # installPhase takes longer than the buildPhase without this:

Are you sure it's not simply reaching a previously unbuilt `doc` target or thereof in order to reach the install target?

In that case you should rather make the buildPhase explicitly build that target in addition to the regular targets via `buildFlags`.
