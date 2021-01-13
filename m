From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bee: init at 0.1.0
Date: Wed, 13 Jan 2021 10:01:16 +0000
Message-ID: <91825.c759341406@nixpkgs.nixlore.dev>
In-Reply-To: <91825@nixpkgs.nixlore.dev>
References: <91825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91825#issuecomment-759341406
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have a reasonable default.nix for bee now that i think should work, but it doesn't compile, because of missing header files:
```
github.com/karalabe/usb
# github.com/karalabe/usb
vendor/github.com/karalabe/usb/hid_enabled.go:22:10: fatal error: ./hidapi/hidapi/hidapi.h: No such file or directory
   22 | #include "./hidapi/hidapi/hidapi.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```
```
github.com/ethereum/go-ethereum/crypto/secp256k1
# github.com/ethereum/go-ethereum/crypto/secp256k1
vendor/github.com/ethereum/go-ethereum/crypto/secp256k1/curve.go:42:10: fatal error: libsecp256k1/include/secp256k1.h: No such file or directory
   42 | #include "libsecp256k1/include/secp256k1.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```
my default.nix:
```
{ stdenv, buildGoModule, fetchFromGitHub, hidapi, secp256k1 }:

buildGoModule rec {
#buildGo114Module rec {
  pname = "bee";
  version = "0.4.1";

  #nativeBuildInputs = [ hidapi secp256k1 ];
  buildInputs = [ hidapi secp256k1 ];

  src = fetchFromGitHub {
    owner = "ethersphere";
    repo = "bee";
    rev = "v${version}";
    sha256 = "1bmgbav52pcb5p7cgq9756512fzfqhjybyr0dv538plkqx47mpv7";
  };

  vendorSha256 = "0j393va4jrg9q3wlc9mgkbpgnn2w2s3k2hcn8phzj8d5fl4n4v2h";

  subPackages = [ "cmd/bee" ];

  meta = with stdenv.lib; {
    homepage = "https://swarm-gateways.net/bzz:/docs.swarm.eth/";
    description = "Ethereum Swarm Bee";
    license = with licenses; [ bsd3 ];
    maintainers = with maintainers; [ paulperegud ];
  };
}
```
as you can see i have specified the dependencies with `buildInputs`, yet the .h files are not available. i've been searching and reading, but to no avail. AFAIU there are no separate `-dev` packages in the Nix universe.

this is also not a very useful error message for a newcomer like me:
```
$ nix-shell pkgs/applications/networking/bee/default.nix 
error: cannot auto-call a function that has an argument without a default value ('stdenv')
```
EDIT: i think i found the right spell, but it didn't help me get any further:
```
nix-shell -E 'with import <nixpkgs> { }; callPackage ./pkgs/applications/networking/bee/default.nix { }'
```
@SuperSandro2000 any hints on what to read/understand, or any examples to look at? i even searched github for `buildGoModule` and tried to find something similar. (sorry if i missed your answer on IRC)
