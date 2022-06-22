From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: add openasar option
Date: Wed, 22 Jun 2022 20:32:00 +0000
Message-ID: <178507.rc904200710@nixpkgs.nixlore.dev>
In-Reply-To: <178507.patch.4ecf88be2dbb@nixpkgs.nixlore.dev>
References: <178507@nixpkgs.nixlore.dev> <178507.patch.4ecf88be2dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178507#discussion_r904200710
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/openasar.nix b/pkgs/applications/networking/instant-messengers/discord/openasar.nix
> @@ -0,0 +1,63 @@
> +{ lib, stdenv, fetchFromGitHub, fetchYarnDeps, nodejs-16_x, yarn, bash, fixup_yarn_lock }:
> +
> +stdenv.mkDerivation rec {

Now re-reading this derivation, I really don't like the fact that we are implementing (yet another) way to build a NPM package.

Can't we use https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/node-packages instead?
