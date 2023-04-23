From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wrapFirefox: add extraBuildCommands escape hatch
Date: Sun, 23 Apr 2023 11:08:18 +0000
Message-ID: <227779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227779
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Adds the `extraBuildCommands` argument to `wrapFirefox`. This allows to write custom wrappers for firefox outside nixpkgs tree, while still utilizing `wrapFirefox` to generate correct `.desktop` files, etc.

An admittedly weird example:

Setting the `GDK_DPI_SCALE` environment variable that would only affect firefox.
A possible solution before this PR:
```nix
let pkgs = import <nixpkgs> { };
in

with pkgs;

let
  firefoxGdkDpiScale = 0.9;
  stage0 = firefox-unwrapped;
  stage1 =
    symlinkJoin
      {
        name = "${stage0.name}";
        paths = [ stage0 ];
        nativeBuildInputs = [ makeWrapper ];
        passthru = stage0;
        postBuild = ''
          wrapProgram $out/bin/firefox \
           --set GDK_DPI_SCALE ${toString firefoxGdkDpiScale}
        '';
      };
in
wrapFirefox stage1 { }
```
```nix

let pkgs = import <nixpkgs> { };
in

with pkgs;

let
  firefoxGdkDpiScale = 0.9;
in
firefox.overrideAttrs (oldAttrs: {
  buildCommand = oldAttrs.buildCommand + ''
    wrapProgram $out/bin/firefox \
     --set GDK_DPI_SCALE ${toString firefoxGdkDpiScale}
  '';
})
```
After this PR:
```nix
with import ./. { };

wrapFirefox firefox-unwrapped {
  extraBuildCommands = ''
    wrapProgram $out/bin/firefox \
      --set GDK_DPI_SCALE 0.75
  '';
}
```
Or just:
```nix
with import ./. { };

firefox.override {
  extraBuildCommands = ''
    wrapProgram $out/bin/firefox \
      --set GDK_DPI_SCALE 0.75
  '';
}
```
###### Things done

- Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/227779
base-commit: 513975ec4b1fc2293ffd48c984f0913817d78626
