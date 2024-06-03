From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging request] Bluemail
Date: Mon, 03 Jun 2024 17:30:23 +0000
Message-ID: <154270.c2145760584@nixpkgs.nixlore.dev>
In-Reply-To: <154270@nixpkgs.nixlore.dev>
References: <154270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154270#issuecomment-2145760584
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who comes up on this thread, here is how I ended up working around it without rebuilding the package itself.
```
{ pkgs, config, lib, ... }:
let
  cfg = config.apps.bluemail;

  bluemail = pkgs.bluemail;

  bluemailWithGPU = pkgs.stdenv.mkDerivation {
  name = "bluemail-with-gpu";
  phases = [ "installPhase" ];
  buildInputs = [ pkgs.makeWrapper ];
  installPhase = ''
    mkdir -p $out/bin
    cp -r ${bluemail}/* $out/
    substituteInPlace $out/share/applications/bluemail.desktop \
      --replace "Exec=bluemail" "Exec=bluemail-gpu"
    makeWrapper ${bluemail}/bin/bluemail $out/bin/bluemail-gpu --add-flags "--in-process-gpu"
  '';
};

  pkgs = import <nixpkgs> { config = { allowUnfree = true; }; };
in {
  options = {
    apps.bluemail.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable the bluemail emailclient.";
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [ bluemailWithGPU ];
  };
}
```
