From: "n-riesco" <n-riesco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: NixOS 23.05: Received signal 11 SEGV_ACCERR 7fe40a36a75a
Date: Fri, 06 Oct 2023 23:43:22 +0000
Message-ID: <259379.c1751505080@nixpkgs.nixlore.dev>
In-Reply-To: <259379@nixpkgs.nixlore.dev>
References: <259379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259379#issuecomment-1751505080
X-GitHub-Login: n-riesco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this issue in two different machines using similar configuration.

I don't think any of the overlays I'm using are relevant to this issue, but in case they are, here's a copy:

```nix
# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).
{
  config,
  pkgs,
  ...
}: {
  nixpkgs.overlays = [
    # Install x11docker v7.4.2 (as v7.6.0 is broken):
    #   https://github.com/mviereck/x11docker/issues/485
    #   https://github.com/mviereck/x11docker/issues/493
    (final: prev: {
      x11docker = prev.x11docker.overrideAttrs (finalAttrs: prevAttrs: rec {
        version = "7.4.2";
        src = prev.fetchFromGitHub {
          owner = "mviereck";
          repo = "x11docker";
          rev = "v${version}";
          sha256 = "sha256-oyxD6VCut7OfFYozdP0D2+ocOvidTrtaYrh0oCfZzBY=";
        };
      });
    })

    ## Install anki v2.1.65:
    ##   https://github.com/NixOS/nixpkgs/pull/229480
    #(final: prev: {
    #  anki = prev.anki.overrideAttrs (finalAttrs: prevAttrs: rec {
    #    version = "2.1.65";
    #    rev = "aa9a734f695d0b0981aa3c0aaa2745ce86832f08";
    #    src = prev.fetchFromGitHub {
    #      owner = "ankitects";
    #      repo = "anki";
    #      rev = version;
    #      hash = "sha256-l+RTot8pJFJDDiapmQdKJ9WfwAuwRFiNJMbX+fBETeU=";
    #      fetchSubmodules = true;
    #    };
    #    cargoDeps = prev.rustPlatform.importCargoLock {
    #      lockFile = prev.fetchurl {
    #        url = "https://raw.githubusercontent.com/euank/nixpkgs/f129e294b3f51ddfc3d1c0e47aac8a3b29ceee07/pkgs/games/anki/Cargo.lock";
    #        hash = "sha256-FtEAmECOTBevdSGX4LJOsNlF6IVEebO0pt2XJi6KbgI=";
    #      };
    #      outputHashes = {
    #        "csv-1.1.6" = "sha256-w728ffOVkI+IfK6FbmkGhr0CjuyqgJnPB1kutMJIUYg=";
    #        "linkcheck-0.4.1" = "sha256-S93J1cDzMlzDjcvz/WABmv8CEC6x78E+f7nzhsN7NkE=";
    #        "percent-encoding-iri-2.2.0" = "sha256-kCBeS1PNExyJd4jWfDfctxq6iTdAq69jtxFQgCCQ8kQ=";
    #      };
    #    };
    #    yarnOfflineCache = prev.fetchYarnDeps {
    #      yarnLock = "${src}/yarn.lock";
    #      hash = "sha256-66mYsHojQQBfLTHd12+/HEf7FKF5Y2RZRFeYRS2yZco=";
    #    };
    #    broken = prev.stdenv.isDarwin;
    #  });
    #})

    # Add missing pkgs in the FHS environment of appimage-run
    # Note: This overlay is required to run `czkawka.appImage`.
    #   https://github.com/NixOS/nixpkgs/issues/68267
    (final: prev: {
      appimage-run = prev.appimage-run.override {
        extraPkgs = pkgs:
          with pkgs; [
            gtk4
          ];
      };
    })

    # firefox: Add action to .desktop file to create a temp profile
    (self: super: let
      launcherName = "firefox-with-new-temp-profile";
      launcherScript = pkgs.writeShellScriptBin "${launcherName}" ''
        firefox -profile `mktemp -d` -no-remote -new-instance "$@"
      '';
    in {
      firefox = super.firefox.overrideAttrs (prevAttrs: {
        desktopItem = prevAttrs.desktopItem.override (prevAttrs: {
          actions =
            prevAttrs.actions
            // {
              new-temp-profile = {
                name = "Open a New Temporary Profile";
                exec = "${launcherScript}/bin/${launcherName} %U";
              };
            };
        });
      });
    })

    # syncthing: install .desktop files and icons
    (self: super: {
      syncthing = super.syncthing.overrideAttrs (oldAttrs: {
        postInstall = ''
          ${oldAttrs.postInstall}

          # .desktop files
          sed -i "s:/usr/bin/syncthing:$out/bin/syncthing:" etc/linux-desktop/syncthing-start.desktop
          sed -i "s:/usr/bin/syncthing -browser-only:$out/bin/syncthing:" etc/linux-desktop/syncthing-ui.desktop
          install -D etc/linux-desktop/syncthing-start.desktop -t $out/share/applications
          install -D etc/linux-desktop/syncthing-ui.desktop -t $out/share/applications

          # icons
          install -D assets/logo-32.png $out/share/icons/hicolor/32x32/apps/syncthing.png
          install -D assets/logo-64.png $out/share/icons/hicolor/64x64/apps/syncthing.png
          install -D assets/logo-128.png $out/share/icons/hicolor/128x128/apps/syncthing.png
          install -D assets/logo-256.png $out/share/icons/hicolor/256x256/apps/syncthing.png
          install -D assets/logo-512.png $out/share/icons/hicolor/512x512/apps/syncthing.png
          install -D assets/logo-only.svg $out/share/icons/hicolor/scalable/apps/syncthing.svg
        '';
      });
    })
  ];
}
```
