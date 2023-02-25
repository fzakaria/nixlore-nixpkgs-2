From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.4.5.62; carla: 2.5.1 -> 2.5.3
Date: Sat, 25 Feb 2023 22:10:26 +0000
Message-ID: <217424.rc1117986066@nixpkgs.nixlore.dev>
In-Reply-To: <217424.rc1117649661@nixpkgs.nixlore.dev>
References: <217424@nixpkgs.nixlore.dev> <217424.rc1117649661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217424#discussion_r1117986066
X-GitHub-Login: Lord-Valen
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

> i suppose it was not your intention to have left rec in in stdenv.mkDerivation rec { in your suggestion?

Oh I didn't notice that I had left `rec` in.	Oops!

> i can't see how the suggestion would improve over inherit (i mean the pname=name bits)

In my opinion, minimizing the contents of a `let` block is typically more readable. It's more immediately apparent what is being given to `mkDerivation`.

> i'm using src.rev on meta.changelog as well for this derivation, and i could always have to use version as well...

If you want to also use rev, you could hoist that up to the `let` block as well.

> i know this rec / no rec may be a minor thing, but I really want to avoid anything that might cause those nix issues.

You're using the `let` block like a `rec` here *anyway* (you're using it for self-reference). The end result was that you added extra boilerplate/clutter (the `inherit`s) to no added benefit. That's why Sandro recommended those changes. Arguably, this use of a `let` block is even more of an anti-pattern than `rec` since it's really just `rec` with extra steps. If you look closely, what nix.dev was suggesting as an alternative to `rec` was exactly the sort of thing I suggested: extract the commonalities to new variables, and put those variables in scope with a `let` block.

All that being said, there isn't really a risk of inifinite recursion using `rec` this way. Either go for the `rec` as Sandro suggested, or use my suggested `let` block. Both are acceptable imo.
