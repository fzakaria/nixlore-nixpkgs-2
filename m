From: "jmoh932" <jmoh932@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build OSX Cocoa application with go_1_{18,19} will failed
Date: Fri, 13 Jan 2023 17:00:12 +0000
Message-ID: <210558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210558
X-GitHub-Login: jmoh932
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building Cocoa application will fail if with go_1_{18,19}, other golang version was not tested. And if I remove the golang dependency, it will just work.

### Steps To Reproduce
``` 
# default.nix
{ pkgs ? import <nixpkgs> { }
, ...
}:
pkgs.stdenv.mkDerivation {
  pname = "cocoa_nix";
  version = "0.0";
  src = ./.;
  buildInputs = with pkgs; [
    clang
    go_1_19
    darwin.apple_sdk.frameworks.QuartzCore
    darwin.apple_sdk.frameworks.Cocoa
  ];
  buildPhase = ''
    clang -x objective-c -framework Cocoa -framework QuartzCore blabla.c
  '';
  installPhase = ''
    mkdir -p "$out"
    mv a.out "$out/"
  '';
}
```
```
// blabla.c
#import <Cocoa/Cocoa.h>
#import <QuartzCore/CAMetalLayer.h>

int main() {
}
```
### Expected behavior

`nix-build` command should be success

### Metadata

Host, macOS Ventura 13.1
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 22.2.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(jack): `"nixpkgs"`
 - nixpkgs: `/Users/jack/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210558
