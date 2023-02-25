From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Sat, 25 Feb 2023 21:26:58 +0000
Message-ID: <217424.rc1117981552@nixpkgs.nixlore.dev>
In-Reply-To: <217424.rc1117649661@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.rc1117649661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1117981552
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/zix/default.nix b/pkgs/development/libraries/audio/zix/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "drobilla";
> +    repo = pname;
> +    rev = "262d4a1522c38be0588746e874159da5c7bb457d";
> +    hash = "sha256-3vuefgnirM4ksK3j9sjBHgOmx0JpL+6tCPb69/7jI00=";
> +  };
> +in stdenv.mkDerivation {
> +  inherit pname version src;

@Lord-Valen i appreciate your suggestion

i'm using src.rev on meta.changelog as well for this derivation, and i could always have to use version as well... i can't see how the suggestion would improve over inherit (i mean the pname=name bits), and i have not seen that pattern or can't remember it, while one could say inherit is a convention.

i suppose it was not your intention to have left `rec` in `in stdenv.mkDerivation rec {` in your suggestion?

i know this rec / no rec may be a minor thing, but I really want to avoid anything that might cause those nix issues.

so i'd appreciate if left that way in packages i maintain until Nix improves in regards to those issues.
