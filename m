From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage on macOS
Date: Wed, 04 Aug 2021 01:55:10 +0000
Message-ID: <132492.c892297354@nixpkgs.nixlore.dev>
In-Reply-To: <132492@nixpkgs.nixlore.dev>
References: <132492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132492#issuecomment-892297354
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @roberth, that was it, I got it to work both with unmodified derivations:
```nix
let
    pkgs = import <nixpkgs> { };
    pkgsLinux = import <nixpkgs> { system = "x86_64-linux"; };

in

pkgs.dockerTools.buildImage {
  name = "hello-docker";
  config = {
    Cmd = [ "${pkgsLinux.hello}/bin/hello" ];
  };
}

```
and overridden derivations:
```nix
let
    pkgs = import <nixpkgs> { };
    pkgsLinux = import <nixpkgs> { system = "x86_64-linux"; };
    pkgsCross = import <nixpkgs> {
        crossSystem = {
            config = "x86_64-unknown-linux-musl";
       };
    };
    myHello = pkgsCross.hello.overrideAttrs ( attrs: rec {
        nativeBuildInputs = [ pkgsLinux.makeWrapper ];
        postFixup = ''
            wrapProgram $out/bin/hello --add-flags "'--greeting=Hello Docker!'"
        '';
    });
in

pkgs.dockerTools.buildImage {
  name = "hello-docker";
  config = {
    Cmd = [ "${myHello}/bin/hello" ];
  };
}
```
I also tested it with `x86_64-unknown-linux-gnu`, and while I hit some issues with the runpath (https://github.com/NixOS/nixpkgs/pull/46534#issuecomment-421347163) and the cross compiler not being cached (https://github.com/NixOS/nixpkgs/issues/101814), they all seemed things I could fix / work around if needed.
