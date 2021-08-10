From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/docker: pass tlsVerify to support http registries
Date: Tue, 10 Aug 2021 16:59:36 +0000
Message-ID: <125211.c896152846@nixpkgs.nixlore.dev>
In-Reply-To: <125211@nixpkgs.nixlore.dev>
References: <125211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125211#issuecomment-896152846
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried to update one of my images with
```
let
  pkgs = import ./nixpkgs.nix { };

  # To enable sandboxing the container has to be started with the --privileged flag and sandbox = true set in /etc/nix/nix.conf.
  nixBase = pkgs.dockerTools.pullImage {
    imageName = "nixos/nix";
    imageDigest = "sha256:d9bb3b85b846eb0b6c5204e0d76639dff72c7871fb68f5d4edcfbb727f8a5653";
    sha256 = "sha256-+ZEWyHjZ65P8Fl0rhFY5e5tGBogHDy3gHhv+lqJaHWs=";
    finalImageTag = "2.3.12";
    finalImageName = "nix";
  };

  haskellBase = pkgs.dockerTools.buildImage {
    name = "jinko-base-layer";
    # depending from nix-base brings certificates support etc
    fromImage = nixBase;
    contents = with pkgs; [
      bashInteractive
      coreutils
      llvm_8.lib
      libxml2
      postgresql.lib # for libpq
      sundials
      liblapack
      gmp
      xz
      openblas
      nlopt
      curl
    ];
  };
in
{
  inherit haskellBase;
  inherit nixBase;

  uncompressedImage = pkgs.runCommand "base-image" { } ''
    mkdir -p $out
    gunzip -c ${haskellBase} > $out/image
  '';
}
```
but I got (nixos-unstable).
```
       last 1 log lines:
       > FATA[0000] unknown flag: --src-tls-verify
 ```
 
 NB: the image hash is wrong but that shouldn't matter
