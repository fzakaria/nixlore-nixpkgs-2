From: "mbleichner" <mbleichner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Wed, 07 May 2025 22:43:00 +0000
Message-ID: <126590.c2860616947@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-2860616947
X-GitHub-Login: mbleichner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a super ugly proof of concept, I made a nixpkgs overlay that basically flattens all `XDG_DATA_DIRS` into a single directory that gets bundled into the package.

It takes really long to build and is probably a very inefficient approach, but it serves to show the performance impact.
```nix
{ config, pkgs, lib, ... }:
let
  plasmashell-workaround = final: prev: {
    kdePackages = prev.kdePackages // {
      plasma-workspace = let
        basePkg = prev.kdePackages.plasma-workspace;
      in pkgs.stdenv.mkDerivation {
        name = "plasma-workspace";
        buildInputs = [ basePkg ];
        dontUnpack = true;
        dontWrapQtApps = true;
        installPhase = ''

          # remove duplicates in XDG_DATA_DIRS to speed up the copy process
          export XDG_DATA_DIRS="$(awk -v RS=: '{ if (!arr[$0]++) { printf("%s%s", !ln++ ? "" : ":", $0) }}' <<< "$XDG_DATA_DIRS")"

          # copy output from base package and make it writable
          mkdir -p $out && cp -r ${basePkg}/. $out/
          chmod u+w $out $out/bin $out/bin/plasmashell

          # copy all XDG_DATA_DIRS into a single directory
          ( IFS=:
            mkdir $out/xdgdata
            for DIR in $XDG_DATA_DIRS; do
              if [[ -d "$DIR" ]]; then
                cp -r $DIR/. $out/xdgdata/
                chmod -R u+w $out/xdgdata
              fi
            done
          )

          # create a wrapper script that replaces the original XDG_DATA_DIRS with the
          # newly created directory and then calls the original plasmashell binary
          cat << EOF > $out/bin/plasmashell
          #!/bin/sh
          export XDG_DATA_DIRS=$out/xdgdata:/run/current-system/sw/share
          exec ${basePkg}/bin/.plasmashell-wrapped "\$@"
          EOF
          chmod a+x $out/bin/plasmashell
        '';

        passthru.providedSessions = basePkg.passthru.providedSessions;
      };
    };
  };
in
{
  nixpkgs.overlays = [ plasmashell-workaround ];
}
```
For some unknown to me reason, this modified plasmashell doesn't get started automatically on boot, but needs to be run be hand (`plasmashell --replace`).
