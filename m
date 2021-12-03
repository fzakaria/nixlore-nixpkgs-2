From: "DiCaius" <DiCaius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `No such file or directory` during postInstall hook of a derivation
Date: Fri, 03 Dec 2021 04:47:19 +0000
Message-ID: <148383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148383
X-GitHub-Login: DiCaius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I had a very simple derivation, it was building fine a couple of days ago but without any changes it started throwing `error: getting status of '/nix/store/22si406d5jr6vhmhybh7qvhgd3xpf7vb-texlive-mptopdf-57347': No such file or directory` error during the `postInstall` hook.

Here's the derivation:
```Nix
  materia-theme = with unstable;
    (let
      theme = {
        dark = {
          bg = "191919";
          fg = "ffffff";
          selBg = "df5f78";
          selBg2 = "d94360";
          materiaView = "212121";
          hdrBg = "d94360";
          hdrFg = "ffffff";
          materiaSurface = "414141";
          materiaColourVariant = "dark";
          roundness = "0";
          menuBg = "d94360";
          menuFg = "ffffff";
        };
        light = {
          bg = "f5f5f5";
          fg = "191919";
          selBg = "df5f78";
          selBg2 = "d94360";
          materiaView = "f0f0f0";
          hdrBg = "d94360";
          hdrFg = "ffffff";
          materiaSurface = "e0e0e0";
          materiaColourVariant = "light";
          roundness = "0";
          menuBg = "d94360";
          menuFg = "ffffff";
        };
      };
    in stdenv.mkDerivation rec {
      pname = "materia-theme";
      version = "af63425f9bbb2ac9bc4853a4357457d743c65308";
      src = fetchFromGitHub {
        owner = "nana-4";
        repo = pname;
        rev = version;
        sha256 = "sha256-+E8eJQcDw4F12MmGrCoFUeGFZzYZWQtY7PVhXVAZRFY=";
      };
      nativeBuildInputs = [
        bc
        fontconfig
        gnome.gnome-shell
        stable.inkscape
        meson
        ninja
        nodePackages.sass
        optipng
      ];
      buildInputs = [ gnome.gnome-themes-extra gdk-pixbuf librsvg wallpaper ];
      propagatedUserEnvPkgs = [ gtk-engine-murrine ];
      mesonFlags = [
        "-Dgnome_shell_version=${
          lib.versions.majorMinor gnome.gnome-shell.version
        }"
      ];
      dontBuild = true;
      postPatch = ''
        export FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf
        HOME=$TEMPDIR
        XDG_DATA_HOME=$TEMPDIR

        patchShebangs .

        ./change_color.sh -o MateriaNixos-Dark <(echo -e "BG=${theme.dark.bg}\nFG=${theme.dark.fg}\nSEL_BG=${theme.dark.selBg}\nSEL_BG2=${theme.dark.selBg2}\nMATERIA_VIEW=${theme.dark.materiaView}\nHDR_BG=${theme.dark.hdrBg}\nMATERIA_SURFACE=${theme.dark.materiaSurface}\nMATERIA_COLOR_VARIANT=${theme.dark.materiaColourVariant}\nROUNDNESS=${theme.dark.roundness}\nMENU_FG=${theme.dark.menuFg}\nMENU_BG=${theme.dark.menuBg}\nMATERIA_STYLE_COMPACT=False\n")

        ./change_color.sh -o MateriaNixos-Dark-Compact <(echo -e "BG=${theme.dark.bg}\nFG=${theme.dark.fg}\nSEL_BG=${theme.dark.selBg}\nSEL_BG2=${theme.dark.selBg2}\nMATERIA_VIEW=${theme.dark.materiaView}\nHDR_BG=${theme.dark.hdrBg}\nMATERIA_SURFACE=${theme.dark.materiaSurface}\nMATERIA_COLOR_VARIANT=${theme.dark.materiaColourVariant}\nROUNDNESS=${theme.dark.roundness}\nMENU_FG=${theme.dark.menuFg}\nMENU_BG=${theme.dark.menuBg}\nMATERIA_STYLE_COMPACT=True\n")

        ./change_color.sh -o MateriaNixos-Light <(echo -e "BG=${theme.light.bg}\nFG=${theme.light.fg}\nSEL_BG=${theme.light.selBg}\nSEL_BG2=${theme.light.selBg2}\nMATERIA_VIEW=${theme.light.materiaView}\nHDR_BG=${theme.light.hdrBg}\nMATERIA_SURFACE=${theme.light.materiaSurface}\nMATERIA_COLOR_VARIANT=${theme.light.materiaColourVariant}\nROUNDNESS=${theme.light.roundness}\nMENU_FG=${theme.light.menuFg}\nMENU_BG=${theme.light.menuBg}\nMATERIA_STYLE_COMPACT=False\n")

        ./change_color.sh -o MateriaNixos-Light-Compact <(echo -e "BG=${theme.light.bg}\nFG=${theme.light.fg}\nSEL_BG=${theme.light.selBg}\nSEL_BG2=${theme.light.selBg2}\nMATERIA_VIEW=${theme.light.materiaView}\nHDR_BG=${theme.light.hdrBg}\nMATERIA_SURFACE=${theme.light.materiaSurface}\nMATERIA_COLOR_VARIANT=${theme.light.materiaColourVariant}\nROUNDNESS=${theme.light.roundness}\nMENU_FG=${theme.light.menuFg}\nMENU_BG=${theme.light.menuBg}\nMATERIA_STYLE_COMPACT=True\n")
      '';
      postInstall = ''
        cp -r /build/.themes/MateriaNixos-Dark $out/share/themes/MateriaNixos-Dark
        cp -r /build/.themes/MateriaNixos-Dark-Compact $out/share/themes/MateriaNixos-Dark-Compact
        cp -r /build/.themes/MateriaNixos-Light $out/share/themes/MateiraNixos-Light
        cp -r /build/.themes/MateriaNixos-Light-Compact $out/share/themes/MateriaNixos-Light-Compact
      '';
      patches = [
        (pkgs.substituteAll {
          backgroundPath = "file://${wallpaper.gnomeFilePath}";
          src = ./greeter-background.patch;
        })
      ];
      meta = with lib; {
        description =
          "Material Design theme for GNOME/GTK based desktop environments";
        homepage = "https://github.com/nana-4/materia-theme";
        license = licenses.gpl2Only;
        platforms = platforms.all;
        maintainers = dicaius;
      };
    });
```
`unstable` points to nix-unstable nixpkgs and `stable` points to 21.04

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a file with the derivation
2. Build it

### Expected behavior
Build normally, the weird thing is that I can't find anywhere where this `texlive-mptopdf` dependency is coming from.

### Screenshots
Not applicable

### Additional context
None.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148383
