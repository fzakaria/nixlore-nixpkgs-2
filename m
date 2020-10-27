From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Tue, 27 Oct 2020 00:43:19 +0000
Message-ID: <90430.rc512350428@nixpkgs.nixlore.dev>
In-Reply-To: <90430.rc512289599@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.rc512289599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r512350428
X-GitHub-Login: berbiche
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

`PATH` was merged with `BYOBU_PATH` since it made no sense to have both
