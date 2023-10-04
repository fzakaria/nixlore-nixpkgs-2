From: "joedevivo" <joedevivo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.rust-rover: fix darwin install
Date: Wed, 04 Oct 2023 15:09:56 +0000
Message-ID: <258814.rc1346037634@nixpkgs.nixlore.dev>
In-Reply-To: <258814.rc1344832025@nixpkgs.nixlore.dev>
References: <258814@nixpkgs.nixlore.dev> <258814.rc1344832025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258814#discussion_r1346037634
X-GitHub-Login: joedevivo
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

I went ahead and reverted back to `$APP_DIR`, since [this doc](https://www.jetbrains.com/help/rust/working-with-the-ide-features-from-command-line.html) says is OK. I think all we lose from the `--wait` flag, described as follows: 

> Wait for the files to be closed before returning to the command prompt.
> 
> For example, you can open file.txt with the following command:
>
> rust --wait file.txt
>
> The shell will be waiting until file.txt is closed.

I'm not sure how important that is, but I would consider it an enhancement to the `jetbrains.*`, as opposed to just getting the `EAP` to work. I may consider that in a separate PR.
