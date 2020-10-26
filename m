From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Mon, 26 Oct 2020 21:48:24 +0000
Message-ID: <90430.rc512289599@nixpkgs.nixlore.dev>
In-Reply-To: <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r512289599
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
> @@ -11,26 +16,52 @@ stdenv.mkDerivation rec {
> [...]
> +      # points to the filename and byobu matches against this to know which backend
> +      # to start with
> +      file=".$(basename $i)"
> +      mv $i $out/bin/$file
> +      makeWrapper "$out/bin/$file" "$out/bin/$(basename $i)" --argv0 $(basename $i) \
> +        --set BYOBU_PATH "${pythonEnv}/bin/python" \
> +        --set BYOBU_PYTHON "${pythonEnv}/bin/python" \
> +        --prefix PATH : ${lib.escapeShellArg (lib.makeBinPath [ vim bc pythonEnv ])}

I'm not entirely sure what `byobu` is exactly, but I think its some kind of terminal-window manager right? If so, you would use it interactively and launch other software through it? In that case prefixing the `pythonEnv` to `PATH` might be very confusing since it overrides the system python.
