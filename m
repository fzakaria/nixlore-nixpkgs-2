From: "stusmall" <stusmall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cooklang-chef
Date: Sun, 31 Dec 2023 00:57:57 +0000
Message-ID: <260025.c1872639154@nixpkgs.nixlore.dev>
In-Reply-To: <260025@nixpkgs.nixlore.dev>
References: <260025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260025#issuecomment-1872639154
X-GitHub-Login: stusmall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote a quick and dirty nix shell script for cook-cli, which apparently a common code base as cooklang-chef.  I think someone could easily take this, clean it up a little and use it for cooklang-chef.  I'm fairly new to nix so I'm sure this isn't ideal and unforuntately I don't have to time to take on the upstream it.  Hope its useful to others here:
```
{ nixpkgs ? import <nixpkgs> { } }:

let
  src = nixpkgs.fetchFromGitHub {
    owner = "cooklang";
    repo = "cookcli";
    rev = "v0.6.0";
    hash = "sha256-d+jPaPYvtFaiWaNyyOpazmhR3LSe5DfKjdM4dkdaQHw=";

  };
in
let
  ui = nixpkgs.buildNpmPackage {
    name = "ui";
    src = "${src}/ui";
    npmDepsHash = "sha256-OTSes4yratfPJippeKfXQSyRmdYw0MbGHU42LzVugl4=";
    makeCacheWritable = true;
    npmFlags = [ "--legacy-peer-deps" ];
    installPhase = ''
      runHook preInstall
      mv public/ $out
      runHook postInstall
    '';
  };
  source = src;
in
let
  cooklang = nixpkgs.rustPlatform.buildRustPackage {
    pname = "cookcli";
    version = "0.6.0";
    src = source;
    cargoHash = "sha256-DYyzo3M/JCl0pXr53KnAUO8UkAJltSXnEW90KPA1aQY=";
    nativeBuildInputs = [ nixpkgs.pkg-config nixpkgs.openssl ];
    buildInputs = [ nixpkgs.openssl ];
    postPatch = ''
      cp -r ${ui}/* "ui/public"
    '';
    OPENSSL_NO_VENDOR = 1;
  };
in
nixpkgs.mkShell {
  buildInputs = [ cooklang ];
}
```
