From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: add replxx option
Date: Sat, 24 Dec 2022 13:09:55 +0000
Message-ID: <203989.rc1056820202@nixpkgs.nixlore.dev>
In-Reply-To: <203989.patch.efbce7d4aa5e@nixpkgs.nixlore.dev>
References: <203989@nixpkgs.nixlore.dev> <203989.patch.efbce7d4aa5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203989#discussion_r1056820202
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -56,7 +66,15 @@ stdenv.mkDerivation rec {
> [...]
> +  + lib.optionalString enableReplxx ''
> +    cp -r ${replxx-submodule} build/replxxLocal/
> +  ''
> +  # Need to adjust ld flags for darwin manually
> +  # https://github.com/dzaima/CBQN/issues/26
> +  + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    makeFlagsArray+=(LD_LIBS="-ldl -lffi")
> +  '';

This should be dropped again, see #205825
