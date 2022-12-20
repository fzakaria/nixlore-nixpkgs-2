From: "W95Psp" <W95Psp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fstar: 2022.01.15 -> 2022.11.19
Date: Tue, 20 Dec 2022 09:39:06 +0000
Message-ID: <205004.rc1053106072@nixpkgs.nixlore.dev>
In-Reply-To: <205004.rc1052500573@nixpkgs.nixlore.dev>
References: <205004@nixpkgs.nixlore.dev> <205004.rc1052500573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205004#discussion_r1053106072
X-GitHub-Login: W95Psp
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

Well, I'm not sure it's needed, the thing is, for now, `nixpkgs-update` (and hence the `r-ryantm` bot) is not able to update F* correctly (for instance: https://r.ryantm.com/log/fstar/2022-12-14.log).
It looks up directly Repology instead of trying to update via tags and fails.
(currently, the most up-to-date F* on Repology is pinned to a version that seems not to exist)

That's why I'm adding this script. But if the problem comes from somewhere else that's indeed useless.
I have no clue how to debug what `r-ryantm` does and why it looks up Repology directly instead of just taking the last github version tag.
