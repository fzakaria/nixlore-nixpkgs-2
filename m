From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Mon, 14 Mar 2022 22:24:03 +0000
Message-ID: <164163.rc826428874@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#discussion_r826428874
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
> @@ -79,13 +79,13 @@ in stdenv.mkDerivation rec {
>               ExtendPersistentImg.sh_ventoy-extend-persistent; do
>          makeWrapper "$VENTOY_PATH/''${f%_*}" "$out/bin/''${f#*_}" \
>                      --prefix PATH : "${lib.makeBinPath buildInputs}" \
> -                    --run "cd '$VENTOY_PATH' || exit 1"
> +                    --chdir "$VENTOY_PATH"

This previously relied upon runtime environment variable expansion of `$VENTOY_PATH`. This will now instead expand at build time.
