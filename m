From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripes: fix darwin build
Date: Wed, 06 Sep 2023 21:29:21 +0000
Message-ID: <253716.rc1317854144@nixpkgs.nixlore.dev>
In-Reply-To: <253716.patch.2d0ae77dbc48@nixpkgs.nixlore.dev>
References: <253716@nixpkgs.nixlore.dev> <253716.patch.2d0ae77dbc48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253716#discussion_r1317854144
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ripes/default.nix b/pkgs/applications/emulators/ripes/default.nix
> @@ -35,16 +36,25 @@ mkDerivation rec {
> [...]
> +    cp -r ${src}/appdir/usr/share $out/share
> +    runHook postInstall
> +  '' else ''
> +    runHook preInstall
>      install -D Ripes $out/bin/Ripes
>      cp -r ${src}/appdir/usr/share $out/share
> +    runHook postInstall
>    '';

```suggestion
  installPhase = ''
    runHook preInstall
  '' + lib.optionalString stdenv.isDarwin ''
    mkdir -p $out/Applications
    cp -r Ripes.app $out/Applications/
    makeBinaryWrapper $out/Applications/Ripes.app/Contents/MacOS/Ripes $out/bin/Ripes
  '' + lib.optionalString stdenv.isLinux ''
    install -D Ripes $out/bin/Ripes
  '' + ''
    cp -r ${src}/appdir/usr/share $out/share
    runHook postInstall
  '';
```
