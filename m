From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optionally install training data with libpostal
Date: Mon, 03 Jul 2023 20:09:05 +0000
Message-ID: <240179.r1509681496@nixpkgs.nixlore.dev>
In-Reply-To: <240179@nixpkgs.nixlore.dev>
References: <240179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240179#pullrequestreview-1509681496
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I attempted to test this by creating a directory with the following files:
#### main.c: (Copied from https://github.com/NixOS/nixpkgs/pull/179613#issue-1289246233)
```c
#include <stdio.h>
#include <stdlib.h>
#include <libpostal/libpostal.h>

int main(int argc, char **argv) {
    // Setup (only called once at the beginning of your program)
    if (!libpostal_setup() || !libpostal_setup_parser()) {
        exit(EXIT_FAILURE);
    }

    libpostal_address_parser_options_t options = libpostal_get_address_parser_default_options();
    libpostal_address_parser_response_t *parsed = libpostal_parse_address("781 Franklin Ave Crown Heights Brooklyn NYC NY 11216 USA", options);

    for (size_t i = 0; i < parsed->num_components; i++) {
        printf("%s: %s\n", parsed->labels[i], parsed->components[i]);
    }

    // Free parse result
    libpostal_address_parser_response_destroy(parsed);

    // Teardown (only called once at the end of your program)
    libpostal_teardown();
    libpostal_teardown_parser();
}
```
#### flake.nix:
```nix
{
  description = "libpostal-test";

  inputs.flake-utils.url = "github:numtide/flake-utils";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/89d0c3d25e6eacc0863595852f5c8da19707697f"; # pull/240179

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = nixpkgs.legacyPackages.${system}; in {
        devShell = import ./shell.nix { inherit pkgs; };
      }
    );
}
```
#### shell.nix:
```nix
{ pkgs }:

let
  libpostal-with-data = pkgs.libpostal.override { withData = true; };
in
pkgs.mkShell {
  buildInputs = with pkgs; [
    libpostal-with-data
    clang
  ];
}
```
I then ran the following commands:
```
$ nix develop
$ clang main.cpp -lpostal
$ ./a.out 
ERR   Error loading transliteration module, dir=(null)
   at libpostal_setup_datadir (libpostal.c:1088) errno: No such file or directory
```
Any idea why I'm getting this error? Have you been able to build a working example?
