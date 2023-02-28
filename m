From: "ofek-ts" <ofek-ts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Akeyless CLI package
Date: Tue, 28 Feb 2023 09:57:07 +0000
Message-ID: <218588.c1447886729@nixpkgs.nixlore.dev>
In-Reply-To: <218588@nixpkgs.nixlore.dev>
References: <218588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218588#issuecomment-1447886729
X-GitHub-Login: ofek-ts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created this nix package, maybe it will help:
```
{ nixpkgs ? import <nixpkgs> {} }:

let
  version = "latest";
  sha256 = "03x792gqgxfsiyd7m03p2hbdm4qnf4y6pdxr40qz5zf7a4rvmz58";
  src = nixpkgs.fetchurl {
    url = "https://akeyless-cli.s3.us-east-2.amazonaws.com/cli/${version}/production/cli-linux-amd64";
    sha256 = sha256;
  };
in
nixpkgs.stdenv.mkDerivation {
  name = "akeyless-cli-${version}";
  src = src;
  phases = [ "installPhase" ];
  installPhase = ''
    mkdir -p $out/bin
    install -m755 ${src} $out/bin/akeyless
  '';
}
```
But it doesn't really track anything to its source, it just adds the binary
