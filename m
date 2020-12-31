From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add documentation for emulators feature in cross infra
Date: Thu, 31 Dec 2020 05:38:36 +0000
Message-ID: <106375.c752851269@nixpkgs.nixlore.dev>
In-Reply-To: <106375@nixpkgs.nixlore.dev>
References: <106375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106375#issuecomment-752851269
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a simple expression, but `/nix/store/lzlk7kn4aw34r9m9hf04qca31s3s8q8l-wine-5.0.3/bin/wine32` doesn't exist.
```nix
{ pkgs ? import <nixpkgs> { }}:
with pkgs;

let
  mingw-hello = pkgsCross.mingw32.hello;
  emul = pkgsCross.mingw32.stdenv.hostPlatform.emulator pkgs;

in
rec {
  runit = writeScript "runit" ''
    #!/usr/bin/env sh
    ${emul} ${mingw-hello}/bin/hello
  '';
}
```
This worked, however
```nix
{ pkgs ? import <nixpkgs> { }}:
with pkgs;

let
  hello-cross = pkgsCross.aarch64-multiplatform.hello;
  emul = pkgsCross.aarch64-multiplatform.stdenv.hostPlatform.emulator pkgs;

in
rec {
  runit = writeScript "runit" ''
    #!/usr/bin/env sh
    ${emul} ${hello-cross}/bin/hello
  '';
}
```
