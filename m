From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: aw-watcher-input
Date: Sun, 06 Apr 2025 20:59:46 +0000
Message-ID: <236733.c2781665300@nixpkgs.nixlore.dev>
In-Reply-To: <236733@nixpkgs.nixlore.dev>
References: <236733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236733#issuecomment-2781665300
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it working with an overlay:
```nix
{ config, lib, pkgs, ... }:
{
  nixpkgs.overlays = [
    (final: prev: {
      aw-watcher-input = pkgs.python3Packages.buildPythonApplication {
        pname = "aw-watcher-input";
        version = "0-unstable";

        src =  pkgs.fetchFromGitHub {
          owner = "ActivityWatch";
          repo = "aw-watcher-input";
          rev = "9bb5045456524b215ae11f422b80ec728c93bac7";
          sha256 = "sha256-T7RIzrv+WzA5gEUlU/0dR1Fl0b8zH8q/q80WMBIosPM=";
        };

        pyproject = true;
        build-system = [ pkgs.python3Packages.poetry-core ];

        dependencies = with pkgs.python3Packages; [
          aw-client
          aw-watcher-afk
        ];

        pythonImportsCheck = [ "aw_watcher_input" ];

        meta = {
          description = "Watches keyboard and mouse activity";
          homepage = "https://github.com/ActivityWatch/aw-watcher-input";
          mainProgram = "aw-watcher-input";
          license = lib.licenses.mpl20;
        };
      };

      activitywatch = prev.activitywatch.override (old: {
        extraWatchers = [ pkgs.aw-watcher-input ];
      });

      pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [ (pyfinal: pyprev: {
        xlib = pyprev.xlib.overridePythonAttrs (oldAttrs: {
          patches = [
            # https://github.com/NixOS/nixpkgs/issues/395872
            (pkgs.fetchpatch {
              name = "xlib-fix-randr-error";
              url = "https://github.com/python-xlib/python-xlib/pull/242/commits/52800b1925c0e15a6d97487750db490f064376d8.patch";
              hash = "sha256-uAaVEOX8227BV+qeYG0tf0sByg4LN2BvfapKkogY4UY=";
            })
          ];
        });
        aw-watcher-afk = pyfinal.callPackage ./aw-watcher-afk.nix {};
      })];
    })
  ];
}
```
`aw-watcher-afk.nix`:
```nix
{
  lib,
  fetchFromGitHub,
  buildPythonPackage,
  poetry-core,
  aw-client,
  xlib,
  pynput,
}:

buildPythonPackage {
  pname = "aw-watcher-afk";
  version = "0.2.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "ActivityWatch";
    repo = "aw-watcher-afk";
    rev = "2dd99ca13c8ef9b14f891a8ddcc74b123482951e";
    hash = "sha256-xSkmvLfSNNz2cPoCsO5t0DSt/ozdshN4oKlLAvZx//A=";
  };

  build-system = [ poetry-core ];

  dependencies = [
    aw-client
    xlib
    pynput
  ];

  pythonRelaxDeps = [
    "python-xlib"
  ];

  pythonImportsCheck = [ "aw_watcher_afk" ];

  meta = with lib; {
    description = "Watches keyboard and mouse activity to determine if you are AFK or not (for use with ActivityWatch)";
    homepage = "https://github.com/ActivityWatch/aw-watcher-afk";
    mainProgram = "aw-watcher-afk";
    license = licenses.mpl20;
  };
}

```
