From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.rust-rover: fix darwin install
Date: Wed, 04 Oct 2023 13:46:17 +0000
Message-ID: <258814.rc1345826691@nixpkgs.nixlore.dev>
In-Reply-To: <258814.rc1344832025@nixpkgs.nixlore.dev>
References: <258814@nixpkgs.nixlore.dev> <258814.rc1344832025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258814#discussion_r1345826691
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/darwin.nix b/pkgs/applications/editors/jetbrains/darwin.nix
> @@ -27,10 +27,10 @@ stdenvNoCC.mkDerivation {
> [...]
>      APP_DIR="$out/Applications/${product}.app"
>      mkdir -p "$APP_DIR"
> -    cp -Tr "${product}.app" "$APP_DIR"
> +    cp -Tr *.app "$APP_DIR"
>      mkdir -p "$out/bin"
>      cat << EOF > "$out/bin/${loname}"
> -    open -na '$APP_DIR' --args "\$@"
> +    open -na '$APP_DIR/Contents/MacOS/${loname}' --args "\$@"

I see, but I wonder if `$APP_DIR/Contents/MacOS/${loname}` is valid for all JetBrains IDEs. Have you run a check via `nixpkgs-review pr 258814`?
