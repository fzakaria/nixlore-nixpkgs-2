From: "mbwk" <mbwk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.protoc-gen-ts: init at 2.9.1
Date: Wed, 24 Jan 2024 23:47:50 +0000
Message-ID: <256170.c1909111919@nixpkgs.nixlore.dev>
In-Reply-To: <256170@nixpkgs.nixlore.dev>
References: <256170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256170#issuecomment-1909111919
X-GitHub-Login: mbwk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aqrln I tried building this with fetchFromGitHub but hit a wall while installing dependencies, seems related to the lockfile? Looks like a common problem people run into with many node packages.
```
Installing dependencies
npm ERR! code ENOTCACHED
npm ERR! request to https://registry.npmjs.org/@protobuf-ts%2fplugin-framework failed: cache mode is 'only-if-cached' but no cached response is available.

npm ERR! Log files were not written due to an error writing to the directory: /nix/store/x77r9dhchrdpr9hsz67gi1q29ca07s93-protoc-gen-ts-2.9.1-npm-deps/_logs
npm ERR! You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies
```
Edited derivation
```nix

{ lib, buildNpmPackage, fetchFromGitHub }:

buildNpmPackage rec {
  pname = "protoc-gen-ts";
  version = "2.9.1";

  packageName = "@protobuf-ts/protoc";
  src = fetchFromGitHub {
    owner = "timostamm";
    repo = "protobuf-ts";
    rev = "v${version}";
    hash = "sha256-Y+i5mJTCIVUU3a2es5A1i0tSvPrNmPCqak93WggKEBc=";
  } + "/packages/plugin";

  npmDepsHash = "sha256-Ei2DdQOMUI+6Z13yIbP6c+1lhktaGsA8M3/Geqd6Mb4=";

  env.PUPPETEER_SKIP_DOWNLOAD = true;
  dontNpmBuild = true;

  meta = {
    changelog =
      "https://github.com/timostamm/protobuf-ts/releases/tag/v${version}";
    description = "Protobuf and RPC for Typescript";
    homepage = "https://github.com/timostamm/protobuf-ts";
    license = lib.licenses.asl20;
    mainProgram = "@protobuf-ts/plugin";
    maintainers = with lib.maintainers; [ ollieP ];
  };
}
```
