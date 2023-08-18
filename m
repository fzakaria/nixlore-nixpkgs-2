From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Fri, 18 Aug 2023 07:17:12 +0000
Message-ID: <239450.rc1298096154@nixpkgs.nixlore.dev>
In-Reply-To: <239450.patch.a8f2eb65876a@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev> <239450.patch.a8f2eb65876a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#discussion_r1298096154
X-GitHub-Login: peterhoeg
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

A minor thing - we don't want the unwrapped binary (assuming that it doesn't work unless wrapped) to "pollute" the global PATH, so better stick it in $out/libexec and adjust the wrapper.
