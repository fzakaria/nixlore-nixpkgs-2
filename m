From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Wed, 01 Jun 2022 22:37:34 +0000
Message-ID: <149812.c1144211945@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-1144211945
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix Audacious by doing this (Nix Shell config):
``` nix
{ pkgs ? import <nixpkgs> {}
}:

let
  audacious = pkgs.symlinkJoin {
    name = "${pkgs.lib.getName pkgs.audacious}-wrapper";
    nativeBuildInputs = [ pkgs.makeWrapper ];
    buildInputs = [ pkgs.gtk3 ];
    paths = [ pkgs.audacious ];
    postBuild = ''
      wrapProgram "$out"/bin/audacious \
        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH"
    '';
  };
in

pkgs.mkShell {
  buildInputs = [
    audacious
  ];
}
```
