From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Distrobox
Date: Mon, 31 Jan 2022 14:20:54 +0000
Message-ID: <156514.c1025788383@nixpkgs.nixlore.dev>
In-Reply-To: <156514@nixpkgs.nixlore.dev>
References: <156514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156514#issuecomment-1025788383
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I make it properly work as system package i based it off [this](https://github.com/VergeDX/config-nixpkgs/blob/a177c194cf1fc9e20f7c2fe7cadee67be0d8edd9/packages/cli/distrobox.nix) and removed shebang patches for export and init to avoid nix paths in podman containers
I don't know how to deal with xhost part proper way
```nix
{ config, pkgs, lib, ... }:

let
  distrobox = pkgs.stdenvNoCC.mkDerivation rec {
    pname = "distrobox";
    version = "1.2.12-dev";

    src = pkgs.fetchgit {
      url = "https://github.com/89luca89/${pname}";
      rev = "aa1fe3769a054c90ffb30be577296b65640f0bdb";
      hash = "sha256-CGeK8HtYZDnDXCh8frVb+MPcLz8UlRBi/1qUBwZ9jeQ=";
    };

    phases = [ "unpackPhase" "installPhase" ];
    unpackPhase = "";

    installPhase = ''
      find . \( -not -name "distrobox-init" -and -not -name "distrobox-export" \) -type f | while read -r x; do patchShebangs "$x"; done
      mkdir -p $out/bin
      ./install -p $_
    '';
  };
in
{
    environment.systemPackages = [ pkgs.xorg.xhost distrobox ];
    virtualisation.podman.enable = true;
    virtualisation.podman.dockerCompat = true;
    environment.shellInit = ''
    [ -n "$DISPLAY" ] && xhost +si:localuser:$USER || true
    '';
}
```
