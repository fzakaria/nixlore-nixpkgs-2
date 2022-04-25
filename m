From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.3 -> 0.4.1
Date: Mon, 25 Apr 2022 10:05:48 +0000
Message-ID: <165600.rc857463796@nixpkgs.nixlore.dev>
In-Reply-To: <165600.patch.b4a661a46740@nixpkgs.nixlore.dev>
References: <165600@nixpkgs.nixlore.dev> <165600.patch.b4a661a46740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165600#discussion_r857463796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -46,12 +58,26 @@ stdenv.mkDerivation rec {
> [...]
> +    wrapProgram $out/bin/mepo_ui_helper_menu.sh\
> +      --prefix PATH : ${lib.makeBinPath menuInputs}
> +    for script in $(grep -l jq out/bin/mepo_ui_menu_*.sh); do
> +      wrapProgram $script --prefix PATH : $out/bin:${lib.makeBinPath [ jq ]}
> +    done
> +    for prog in $out/bin/mepo*; do
> +      if [ ! -f $out/bin/.$(basename $prog)-wrapped ]; then
> +        wrapProgram $prog --prefix PATH : $out/bin

```suggestion
        wrapProgram $prog --suffix PATH : $out/bin
```
