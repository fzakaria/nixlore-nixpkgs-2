From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Wed, 01 Jun 2022 22:38:15 +0000
Message-ID: <149812.c1144212423@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-1144212423
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works for Carla as well:
``` nix
{ pkgs ? import <nixpkgs> {}
}:

let
  carla = pkgs.symlinkJoin {
    name = "${pkgs.lib.getName pkgs.carla}-wrapper";
    nativeBuildInputs = [ pkgs.makeWrapper ];
    buildInputs = [ pkgs.gtk3 ];
    paths = [ pkgs.carla ];
    postBuild = ''
      wrapProgram "$out"/bin/carla \
        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
    '';
  };
in

pkgs.mkShell {
  buildInputs = [
    carla
  ];
}
```
