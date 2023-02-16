From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adi1090x-plymouth-themes: init at 2020-12-28
Date: Thu, 16 Feb 2023 20:24:10 +0000
Message-ID: <215693.rc1108987414@nixpkgs.nixlore.dev>
In-Reply-To: <215693.patch.d8747030598e@nixpkgs.nixlore.dev>
References: <215693@nixpkgs.nixlore.dev> <215693.patch.d8747030598e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215693#discussion_r1108987414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adi1090x-plymouth-themes/default.nix b/pkgs/data/themes/adi1090x-plymouth-themes/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    installPhase = ''
> +      mkdir -p $out/share/plymouth/themes
> +      for theme in ${toString selectedThemes}; do
> +        mv $theme $out/share/plymouth/themes/$theme
> +      done
> +      find $out/share/plymouth/themes/ -name \*.plymouth -exec sed -i "s@\/usr\/@$out\/@" {} \;
> +    '';
> +    meta = with lib; {

```suggestion
  stdenv.mkDerivation {
    pname = "adi1090x-plymouth-themes";
    inherit version srcs;

    nativeBuildInputs = [
      unzip
    ];

    sourceRoot = ".";
    unpackCmd = "tar xzf $curSrc";

    installPhase = ''
      mkdir -p $out/share/plymouth/themes
      for theme in ${toString selectedThemes}; do
        mv $theme $out/share/plymouth/themes/$theme
      done
      find $out/share/plymouth/themes/ -name \*.plymouth -exec sed -i "s@\/usr\/@$out\/@" {} \;
    '';

    meta = with lib; {
```
lets make that a bit nicer
