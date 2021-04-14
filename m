From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add PeerTube package (v3.1.0), without module
Date: Wed, 14 Apr 2021 17:56:21 +0000
Message-ID: <119319.c819718854@nixpkgs.nixlore.dev>
In-Reply-To: <119319@nixpkgs.nixlore.dev>
References: <119319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119319#issuecomment-819718854
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the effort into packaging PeerTube.
> However, I don't understand the package's complexity around yarn. It seems unnecessary to me.
> 
> I ran in the PeerTube source directory on commit e81af30 (I admit v3.1.0 seems to have a somehow broken `yarn.lock` file, but that could be fixed):
> 
> ```shell
> nix-shell -p yarn yarn2nix nodejs python3
> yarn install --production
> yarn2nix > yarn.nix
> ```
> 
> (Be sure to have a recent yarn2nix with [nix-community/yarn2nix#130](https://github.com/nix-community/yarn2nix/pull/130), I _think_ it solves the problem with `http-node` dependency but I didn't checked).
> 
> Then I copied `yarn.nix` to the nixpkgs package's directory, plus this `default.nix` file:
> 
> ```nix
> { stdenv, lib, fetchFromGitHub, mkYarnPackage, yarn2nix-moretea }:
> 
> mkYarnPackage rec {
>   pname = "peertube";
>   version = "3.1.0-e81af30";
> 
>   src = fetchFromGitHub {
>     owner = "Chocobozzz";
>     repo = "PeerTube";
>     rev = "e81af3000f1881ec5041678ae54b402b0314bd42";
>     sha256 = "0cwgla4w27cbygf8rkjpr0bqgqwbb332yvla1jbhrgd86rkn47x9";
>   };
> 
>   yarnNix = ./yarn.nix;
>   yarnFlags = yarn2nix-moretea.defaultYarnFlags ++ [ "--production" ];
> }
> ```
> 
> This builds correctly on top of your commit.
> However, the package is somewhat broken: the `$out/bin/peertube` symlink is broken. This is probably something related to the dist phase? But I think it can be fixed without the yarn-related scaffolding.
> The dependencies (youtube-dl?) can be added if needed (or maybe they should just be in the future NixOS' module $PATH).
> Please tell me if I'm wrong or if I missed something (client? dist?)

Tbh I don't understand too much about yarn. But I tried for several weeks to get this to work from scratch. There's some dependencies in the package.json that are forced to use a certain version and that didn't seem to work with `yarn install --offline`. The approach in this package wsa done by @immae after I struggled for multiple weeks.

There's indeed also the patch for the yarn.lock and the bcrypt special need.

Also, in your example, you don't have the server and the client dists built both.
