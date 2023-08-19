From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Sat, 19 Aug 2023 09:38:44 +0000
Message-ID: <239450.rc1299163565@nixpkgs.nixlore.dev>
In-Reply-To: <239450.rc1298096154@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev> <239450.rc1298096154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#discussion_r1299163565
X-GitHub-Login: TheBrainScrambler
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

I don't have an use case myself. It's interesting, I thought there would be more packages exposing their unwrapped version, it's good to know that I was wrong. There's just one lol:
- [0ad](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/0ad/default.nix#L6)

There are also packages that somehow provide an unwrapped version but which won't run because they are missing libraries otherwise ?
- [prismlauncher](https://github.com/NixOS/nixpkgs/blob/6e1fe01570b8eed68e5969ee6c5fc77159891ed0/pkgs/top-level/all-packages.nix#L38014)
- [xonotic](https://github.com/NixOS/nixpkgs/blob/6e1fe01570b8eed68e5969ee6c5fc77159891ed0/pkgs/top-level/all-packages.nix#L38425)

(there is also heroic in the games folder which exposes an unwrapped version, but I don't know how it classifies here and besides it's not a game)

So perhaps the right approach would be instead to not expose the unwrapped version, and fix this in those packages that I listed too.
