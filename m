From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fstar: 2022.01.15 -> 2022.11.19
Date: Mon, 19 Dec 2022 18:18:14 +0000
Message-ID: <205004.rc1052500573@nixpkgs.nixlore.dev>
In-Reply-To: <205004.patch.f961c2b582b9@nixpkgs.nixlore.dev>
References: <205004@nixpkgs.nixlore.dev> <205004.patch.f961c2b582b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205004#discussion_r1052500573
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fstar/default.nix b/pkgs/development/compilers/fstar/default.nix
> @@ -61,6 +61,15 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  passthru.updateScript = writeScript "update-fstar" ''
> +      #!/usr/bin/env nix-shell
> +      #!nix-shell -i bash -p git gnugrep common-updater-scripts
> +      set -eu -o pipefail
> +
> +      version="$(git ls-remote --tags git@github.com:FStarLang/FStar.git | grep -Po 'v\K\d{4}\.\d{2}\.\d{2}' | sort | tail -n1)"

Is this needed? It looks like the normal update scripts could handle this?
