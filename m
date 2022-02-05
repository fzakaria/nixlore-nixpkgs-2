From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: improve overridability; set plugin dir through the environment
Date: Sat, 05 Feb 2022 17:58:20 +0000
Message-ID: <158246.rc800083427@nixpkgs.nixlore.dev>
In-Reply-To: <158246.rc800083347@nixpkgs.nixlore.dev>
References: <158246@nixpkgs.nixlore.dev> <158246.rc800083347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158246#discussion_r800083427
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/wrapper.nix b/pkgs/applications/misc/zathura/wrapper.nix
> @@ -11,7 +11,7 @@ symlinkJoin {
>    in ''
>      makeWrapper ${zathura_core.bin}/bin/zathura $out/bin/zathura \
>        --prefix PATH ":" "${lib.makeBinPath [ file ]}" \
> -      --add-flags --plugins-dir="$out/lib/zathura"
> +      --set ZATHURA_PLUGINS_PATH "$out/lib/zathura"

and if we keep `--plugins-dir`, can ZATHURA_PLUGINS_PATH override it, i.e., why did you change this ?
