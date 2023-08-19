From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Sat, 19 Aug 2023 00:15:24 +0000
Message-ID: <239450.rc1298940328@nixpkgs.nixlore.dev>
In-Reply-To: <239450.rc1298096154@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev> <239450.rc1298096154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#discussion_r1298940328
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fallout-ce/build.nix b/pkgs/games/fallout-ce/build.nix
> @@ -0,0 +1,77 @@
> [...]
> +      --replace "{fpattern_SOURCE_DIR}" "${fpattern}/include" \
> +      --replace "$/nix/" "/nix/"
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D ${pname} $out/bin/${pname}-unwrapped

I don't mind either way, there are a few examples of the `libexec` approach already as this assets dir problem is common for games.

1. [rott](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/rott/default.nix#L52)
2. [vessel](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/vessel/default.nix#L64)
3. [openmw](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/openmw/tes3mp.nix#L139)
4. [nethack](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/nethack/default.nix#L143)

@TheBrainScrambler Unless you personally have a use case for the `-unwrapped` being on PATH then I'm leaning more towards YAGNI.
