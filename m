From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-nine-standalone: init at 0.9
Date: Wed, 12 Apr 2023 15:26:23 +0000
Message-ID: <220853.rc1164299155@nixpkgs.nixlore.dev>
In-Reply-To: <220853.rc1163407572@nixpkgs.nixlore.dev>
References: <220853@nixpkgs.nixlore.dev> <220853.rc1163407572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220853#discussion_r1164299155
X-GitHub-Login: SuperSandro2000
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

So we can replace ``[[ -x "$out"/bin/wine ]]`` and ``[[ -x "$out"/bin/wine64 ]]`` with stdenv.is32Bit and stdenv.is64Bit?
