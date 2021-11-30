From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sane: cleanup & new option
Date: Tue, 30 Nov 2021 15:59:58 +0000
Message-ID: <137028.c982775042@nixpkgs.nixlore.dev>
In-Reply-To: <137028@nixpkgs.nixlore.dev>
References: <137028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137028#issuecomment-982775042
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch Yes, we share the same definition. I'll just go with code since words are failing me:
(sorry about the bad formatting, in a rush)

Currently: (simplified)
```nix
{
  overridenPkg = pkgs.sane-backends.override {
    scanSnapDriversUnfree = config.hardware.sane.drivers.scanSnap.enable;
    scanSnapDriversPackage = config.hardware.sane.drivers.scanSnap.package;
  };

  wrapHelper = pkgs.writeScriptBin "sane-wrap" ''
    ${
      concatStringsSep "\n"
        (mapAttrsToList (name: value: ''export ${name}="${value}"'') env)
    }
    exec $@
  '';


  wrappedPkg = pkgs.runCommand "sane-backends-wrapper"
    {
      buildInputs = with pkgs; [ makeWrapper coreutils ];
    }
    (
      let op = overridenPkg;
      in "# imagine makeWrapper calls"
    );

environment.systemPackages = [ wrappedPkg wrapHelper ... ];
}
```
`sane-backends` is only overridden for this. Only the `nixos-system` derivation needs to be rebuilt.

<hr>

With an overlay:
```nix
{
  pkg = pkgs.sane-backends.override {
    scanSnapDriversUnfree = config.hardware.sane.drivers.scanSnap.enable;
    scanSnapDriversPackage = config.hardware.sane.drivers.scanSnap.package;
  };
# [...]
nixpkgs.overlays = [
      (self: super: {
         sane-backends = pkg;
      })
    ];
}
```
```sh
ckie@cookiemonster ~/git/nixpkgs -> rg -l sane-backends pkgs
pkgs/applications/graphics/fbida/default.nix
pkgs/applications/graphics/gscan2pdf/default.nix
pkgs/applications/office/libreoffice/default.nix
pkgs/applications/graphics/sane/xsane.nix
pkgs/applications/graphics/sane/frontends.nix
pkgs/applications/graphics/sane/backends/default.nix
pkgs/applications/graphics/sane/backends/airscan/default.nix
pkgs/applications/kde/libksane.nix
pkgs/applications/misc/masterpdfeditor4/default.nix
pkgs/applications/misc/lutris/fhsenv.nix
pkgs/applications/misc/masterpdfeditor/default.nix
pkgs/applications/misc/gImageReader/default.nix
pkgs/tools/graphics/scanbd/default.nix
pkgs/desktops/gnome/core/simple-scan/default.nix
# [...more cut...]
```
In this case, changing `config.hardware.sane.drivers.scanSnap.enable` would trigger a fairly significant amount of builds that (I think) won't be covered by Hydra.
