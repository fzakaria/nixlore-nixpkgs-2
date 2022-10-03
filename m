From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix fs-uae-launcher Qt wrapping issue
Date: Mon, 03 Oct 2022 12:46:28 +0000
Message-ID: <194206.rc985741293@nixpkgs.nixlore.dev>
In-Reply-To: <194206.patch.48f810bd79db@nixpkgs.nixlore.dev>
References: <194206@nixpkgs.nixlore.dev> <194206.patch.48f810bd79db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194206#discussion_r985741293
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/fs-uae/launcher.nix b/pkgs/applications/emulators/fs-uae/launcher.nix
> @@ -15,29 +10,26 @@ stdenv.mkDerivation rec {
> [...]
> +    wrapQtApp "$out/bin/fs-uae-launcher" --set PYTHONPATH "$PYTHONPATH" \
> +      "''${gappsWrapperArgs[@]}" --prefix PATH : ${lib.makeBinPath [ fsuae ]}
>    '';
>  
>    meta = with lib; {
>      homepage = "https://fs-uae.net";
>      description = "Graphical front-end for the FS-UAE emulator";
>      license = lib.licenses.gpl2Plus;

```suggestion
    license = licenses.gpl2Plus;
```
