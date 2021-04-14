From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Wed, 14 Apr 2021 14:57:24 +0000
Message-ID: <105026.c819585042@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-819585042
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, here's how I've been using it:

Clone https://github.com/thefloweringash/nixpkgs to ~/Developer/vendor/nixpkgs, and check out the apple-silicon branch

For casual tests, you can run individual packages via nix-shell - eg:

```sh
nix-shell --argstr system aarch64-darwin -I nixpkgs=/Users/jon/Developer/vendor/nixpkgs -p nodejs-15_x
```

will give you M1-native `node`.


In a full-blown project with many dependencies, I use `niv` to manage sources. I've added the apple-silicon branch - 
```shellsession
$ niv add thefloweringash/nixpkgs -n apple-silicon -b apple-silicon
```
 and then mix-and-match x86 & arm sources depending on which packages are working on the M1. Here's a sample of my shell.nix :

```nix
{
  sources ? import ./nix/sources.nix,
  pkgs ? import sources.nixpkgs {},
  apple ? import sources.apple-silicon { localSystem = "aarch64-darwin"; }
}:
let
  gems = pkgs.callPackage ./nix/bundlerEnv.nix { };
  nodejs = apple.nodejs-15_x;
in pkgs.mkShell {
  buildInputs = [
    nodejs
    (apple.yarn.override { inherit nodejs; })
    apple.memcached
    pkgs.sox
    pkgs.ffmpeg
    gems
  ];
}
```

which gives me M1 node/yarn/memcached, and Rosetta sox/ffmpeg/ruby.


(This isn't totally the full story - that's going to force aarch64-darwin binaries on all users of shell.nix, even on an intel mac, which is probably not going to go well.  So in my full config I check for the presence of a `./nix/m1` file and conditionally use the `apple` source package based on that. I can share it if it sounds interesting, but I think it's pretty hacky, would be interested to see what a better approach would be...)
