From: "silky" <silky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage: runAsRoot can't run when a folder is part of 'contents'
Date: Wed, 07 Apr 2021 12:41:36 +0000
Message-ID: <118722.c814881823@nixpkgs.nixlore.dev>
In-Reply-To: <118722@nixpkgs.nixlore.dev>
References: <118722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118722#issuecomment-814881823
X-GitHub-Login: silky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it has to do somehow with the fact that this command is running in a virtual machine.

A "workaround" is to wrap the folder in a derivation:
```
{ pkgs ? import <nixpkgs> {} }:
rec {
  wrap = path: pkgs.stdenv.mkDerivation {
    name = "wrapped";
    src = path;
    installPhase = "ln -s $src $out";
  };

  doom = pkgs.dockerTools.buildImage {
    name = "doomed";
    tag  = "latest";

    contents = [
      (wrap ./folder)
      pkgs.coreutils
      pkgs.bashInteractive
    ];

    config = {
      Cmd = ["/bin/bash"];
    };

    runAsRoot = ''
      touch doomed
    '';
  };
}
```
I don't quite know enough nix to know if this is committing some major crime of misunderstanding or something.
