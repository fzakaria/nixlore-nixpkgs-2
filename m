From: "lbartl" <lbartl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radicale DecSync
Date: Fri, 30 Sep 2022 12:56:54 +0000
Message-ID: <124881.c1263541112@nixpkgs.nixlore.dev>
In-Reply-To: <124881@nixpkgs.nixlore.dev>
References: <124881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124881#issuecomment-1263541112
X-GitHub-Login: lbartl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the following home-manager configuration for Radicale with DecSync:
```nix
{ config, pkgs, lib, ... }:

let
  libdecsync = pkgs.python3Packages.buildPythonPackage rec {
    pname = "libdecsync";
    version = "2.2.1";

    src = pkgs.python3Packages.fetchPypi {
      inherit pname version;
      hash = "sha256-Mukjzjumv9VL+A0maU0K/SliWrgeRjAeiEdN5a83G0I=";
    };
  };
  radicale-storage-decsync = pkgs.python3Packages.buildPythonPackage rec {
    pname = "radicale_storage_decsync";
    version = "2.1.0";

    src = pkgs.python3Packages.fetchPypi {
      inherit pname version;
      hash = "sha256-X+0MT5o2PjsKxca5EDI+rYyQDmUtbRoELDr6e4YXKCg=";
    };

    buildInputs = [ pkgs.radicale ];
    propagatedBuildInputs = [ libdecsync pkgs.python3Packages.setuptools ];
  };
  radicale-decsync = pkgs.radicale.overrideAttrs (old: {
    propagatedBuildInputs = old.propagatedBuildInputs ++ [ radicale-storage-decsync ];
  });
  radicale-config = pkgs.writeText "radicale-config"
    ''
      [storage]
      type = radicale_storage_decsync
      filesystem_folder = ${config.xdg.dataHome}/radicale
      decsync_dir = ${config.xdg.dataHome}/decsync
    '';
in
  {
    systemd.user.services.radicale = {
      Unit.Description = "Radicale with DecSync";
      Service = {
        ExecStart = "${radicale-decsync}/bin/radicale -C ${radicale-config}";
        Restart = "on-failure";
      };
      Install.WantedBy = [ "default.target" ];
    };
  }
```
It's not perfect, it uses the precompiled `libdecsync` from the python package (this was also an issue in #127632, but I did not manage to compile it with nix) and it uses `radicale` as `buildInput` for `radicale-storage-decsync` and then overrides the `propagatedBuildInputs` of `radicale`, but I don't know if there is a better way.
