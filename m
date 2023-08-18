From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Fri, 18 Aug 2023 13:30:11 +0000
Message-ID: <239450.rc1298455616@nixpkgs.nixlore.dev>
In-Reply-To: <239450.rc1298096154@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev> <239450.rc1298096154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#discussion_r1298455616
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

Lol this is exactly what was done before, and I insisted on getting the unwrapped version. The unwrapped binary still works, it's just that it will try to load the assets in the current directory only, while the wrapper will use $XDG_DATA_HOME. I wanted to keep that unwrapped binary in case someone doesn't want assets in $XDG_DATA_HOME and instead wants to make his own wrapper (or no wrapper at all).
