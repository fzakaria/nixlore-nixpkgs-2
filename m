From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship prompt failing to build on MacOs
Date: Mon, 07 Mar 2022 02:02:35 +0000
Message-ID: <160876.c1060113970@nixpkgs.nixlore.dev>
In-Reply-To: <160876@nixpkgs.nixlore.dev>
References: <160876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160876#issuecomment-1060113970
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just managed to get `mac-notification-sys` building as its own derivation from a checkout of the repo using the following derivation:
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs;

rustPlatform.buildRustPackage {
  pname = "mac-notification-sys";
  version = "0.3.1";

  src = ./.;

  cargoSha256 = "sha256-HX84vkTIk/gI/40kfFKKW3ORgH+hKg18SxW0xQuLGSs=";

  buildInputs = with darwin.apple_sdk.frameworks; [ Cocoa Foundation AppKit CoreServices ];

  NIX_CFLAGS_COMPILE = [
    # disable modules, otherwise we get redeclaration errors
    "-fno-modules"
    # link AppKit since we don't get it from modules now
    "-framework" "AppKit"
  ];
}
```
This is very hacky, especially using `NIX_CFLAGS_COMPILE` to override the `-fmodules` in the build script. The build script could be patched instead to remove that, but I couldn't figure out how to use `cc::Build::flag` to link AppKit.

I'm also not sure offhand how to override cargo dependencies of packages, so I don't know how to take this hack and apply it to starship.

I do wonder what the fundamental issue here is. The build script specifies `-fmodules`, but surely this isn't the only package in Nix that enables Obj-C modules. I don't understand why using modules produces redeclaration errors, I'm guessing it has to do with the way stdenv is built in stages. I didn't dig too much into this but my guess at the moment is the various frameworks reference dependencies (like libobjc) from the previous stdenv stage. But again, I find it hard to believe that no other nixpkgs derivation builds Obj-C code with modules.
