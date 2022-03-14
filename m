From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Mon, 14 Mar 2022 22:41:45 +0000
Message-ID: <164163.rc826437949@nixpkgs.nixlore.dev>
In-Reply-To: <164163.rc826428874@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev> <164163.rc826428874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#discussion_r826437949
X-GitHub-Login: ncfavier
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

Nope. The outer quotes are double so variables are expanded.

```
~ $ foo=bar; echo "cd '$foo'"
cd 'bar'
```
