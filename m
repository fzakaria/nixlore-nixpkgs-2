From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writers.makeScriptWriter: fix on Darwin\MacOS
Date: Tue, 28 Jul 2020 19:35:33 +0000
Message-ID: <93757.rc461824118@nixpkgs.nixlore.dev>
In-Reply-To: <93757.patch.6fe292d72170@nixpkgs.nixlore.dev>
References: <93757@nixpkgs.nixlore.dev> <93757.patch.6fe292d72170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93757#discussion_r461824118
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/default.nix b/pkgs/build-support/writers/default.nix
> @@ -22,7 +22,30 @@ rec {
> [...]
> +      # On darwin a script cannot be used as an interpreter in a shebang but
> +      # there doesn't seem to be a limit to the size of shebang and multiple
> +      # arguments to the interpreter are allowed.
> +      if [[ -n "${toString pkgs.stdenvNoCC.isDarwin}" ]] && isScript $interpreter
> +      then
> +        wrapperInterpreterLine=$(head -1 "$interpreter" | tail -c+3)
> +        # Get first word from the line (note: xargs echo remove leading spaces)
> +        wrapperInterpreter=$(echo "$wrapperInterpreterLine" | xargs echo | cut -d " " -f1)

I don’t quite understand how this is intended to work.

If `$interpreter` is a binary, it will go through the binary until it finds the first `\n`, right? But binaries can also have \0 at arbitrary positions and such …

The code seems a little confused to me, I can’t see how it would work for all interpreters.
