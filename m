From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ISW drivers for fan and power control in MSI laptops
Date: Wed, 21 Jul 2021 23:41:52 +0000
Message-ID: <129954.c884566221@nixpkgs.nixlore.dev>
In-Reply-To: <129954@nixpkgs.nixlore.dev>
References: <129954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129954#issuecomment-884566221
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

isw-module.nix
```nix
{ config, lib, pkgs, ... }:

with lib;
let
  cfg = config.services.isw;
  defaultConf = "${pkgs.isw}/etc/isw.conf";
in
{
  options = {
    services.isw = {
      enable = mkEnableOption "msi laptop fan profile daemon";

      configFile = mkOption {
        type = types.nullOr types.path;
        default = null;
        description = ''
          The path to the <filename>isw.conf</filename> file. Leave
          to null to use the default config file included in the package
        '';
      };
    };
  };

  config = mkIf cfg.enable {
    environment.systemPackages = [ pkgs.isw ];

    environment.etc."isw.conf".source =
      if cfg.configFile == null then defaultConf else cfg.configFile;

    boot.kernelModules = [ "ec_sys" ];
    boot.extraModprobeConfig = "options ec_sys write_support=1";

    systemd = {
      packages = [ pkgs.isw ];
      services.isw = {
        wantedBy = [ "multi-user.target" ];
      };
    };
  };
}
```
isw.nix
```nix
{ lib, stdenv, fetchFromGitHub, python3, coreutils }:

stdenv.mkDerivation rec {
  pname = "isw";
  # Release is old and missing features such as setting the battery charging limit
  version = "unstable-2021-02-26";

  src = fetchFromGitHub {
    owner = "YoyPa";
    repo = pname;
    rev = "7c88670504ecd4462b1825a55bdb0be2944dfe94";
    sha256 = "13ax1npr6mwk8zg725vm4n5x58g4lf87crdw92yj1w7lnn0dxp8w";
  };

  buildInputs = [ python3 coreutils ];

  dontBuild = true;
  dontConfigure = true;

  postPatch = ''
    patchShebangs isw
    substituteInPlace usr/lib/systemd/system/isw@.service \
      --replace "/usr/bin/sleep" "${coreutils}/bin/sleep" \
      --replace "/usr/bin/isw" "$out/bin/isw"
  '';

  installPhase = ''
    runHook preInstall

    install -Dm644 etc/isw.conf $out/etc/isw.conf
    install -Dm644 usr/lib/systemd/system/isw@.service $out/lib/systemd/system/isw@.service
    install -Dm644 isw $out/bin/isw

    runHook postInstall
  '';

  meta = with lib; {
    description = "Fan control tool for MSI gaming series laptops";
    homepage = "https://github.com/YoyPa/isw";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ ];
  };
}
```
add to configuration.nix
```nix
nixpkgs.overlays = [
	(self: super: {
		isw = super.callPackage ./isw.nix { };
	})
];

imports = [
	import ./isw-module.nix
];
```
