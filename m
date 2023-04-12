From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-nine-standalone: init at 0.9
Date: Wed, 12 Apr 2023 06:03:17 +0000
Message-ID: <220853.rc1163660430@nixpkgs.nixlore.dev>
In-Reply-To: <220853.rc1163407572@nixpkgs.nixlore.dev>
References: <220853@nixpkgs.nixlore.dev> <220853.rc1163407572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220853#discussion_r1163660430
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine-nine-standalone/default.nix b/pkgs/applications/emulators/wine-nine-standalone/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  postBuild = ''
> +    [[ -x "$out"/bin/wine ]] && wrapProgram "$out"/bin/wine \
> +      --prefix WINEDLLPATH ':' ${lib.escapeShellArg "${nine32}/lib/wine"} \
> +      --prefix WINEDLLPATH ':' ${lib.escapeShellArg "${nine64}/lib/wine"}
> +
> +    [[ -x "$out"/bin/wine64 ]] && wrapProgram "$out"/bin/wine64 \
> +      --prefix WINEDLLPATH ':' ${lib.escapeShellArg "${nine32}/lib/wine"} \
> +      --prefix WINEDLLPATH ':' ${lib.escapeShellArg "${nine64}/lib/wine"}

How so? The toplevel passes the following inputs to this package:
```
    nine32 = pkgsi686Linux.wine-nine-standalone-unwrapped;
    nine64 = wine-nine-standalone-unwrapped;
```
So on a 32 bit system, nine64 is actually the 32 bit build, and we just prefix WINEDLLPATH with the same value twice (and because of how `wrapProgram --prefix` works, the final value only contains it once).

For pure 32 bit wine packages on a 64 bit system, we do add the 64 bit version to the path, but that's no big deal, wine will just not use it.
