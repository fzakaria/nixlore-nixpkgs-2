From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-nine-standalone: init at 0.9
Date: Wed, 12 Apr 2023 06:04:08 +0000
Message-ID: <220853.rc1163660966@nixpkgs.nixlore.dev>
In-Reply-To: <220853.rc1163407442@nixpkgs.nixlore.dev>
References: <220853@nixpkgs.nixlore.dev> <220853.rc1163407442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220853#discussion_r1163660966
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine-nine-standalone/default.nix b/pkgs/applications/emulators/wine-nine-standalone/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +    [[ -x "$out"/bin/wine64 ]] && wrapProgram "$out"/bin/wine64 \
> +      --prefix WINEDLLPATH ':' ${lib.escapeShellArg "${nine32}/lib/wine"} \
> +      --prefix WINEDLLPATH ':' ${lib.escapeShellArg "${nine64}/lib/wine"}
> +
> +    # Convenience symlink for ninewinecfg
> +    # Many wine commands like wineboot resolve to `wine $0.exe "$@"`
> +    ln -s wineboot "$out"/bin/ninewinecfg

Yeah, I know, @bb010g pushed me to defensively quote everything anyway and it doesn't hurt.
