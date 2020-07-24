From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writers.makeScriptWriter: fix on Darwin\MacOS
Date: Fri, 24 Jul 2020 10:36:40 +0000
Message-ID: <93757.rc459976849@nixpkgs.nixlore.dev>
In-Reply-To: <93757.rc459974049@nixpkgs.nixlore.dev>
References: <93757@nixpkgs.nixlore.dev> <93757.rc459974049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93757#discussion_r459976849
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -22,7 +22,21 @@ rec {
> [...]
>      }) ''
> -      echo "#! $interpreter" > $out
> +      # On darwin a script cannot be used as an interpreter in a shebang but
> +      # there doesn't seem to be a limit to the size of shebang and multiple
> +      # arguments to the interpreter are allowed.
> +      if [[ -n "${toString pkgs.stdenvNoCC.isDarwin}" ]] && isScript $interpreter
> +      then
> +        wrapperInterpreter=$(head -1 "$interpreter" | tail -c+3)

I believe that would be indeed quite rare. It's not the case for any of the script writer provided in `lib.writers`. If a user tries to pass such interpreter, we could throw an error here and they should be able to fix it.
