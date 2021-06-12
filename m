From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Sat, 12 Jun 2021 19:10:24 +0000
Message-ID: <113940.rc650425078@nixpkgs.nixlore.dev>
In-Reply-To: <113940.r682347040@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev> <113940.r682347040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#discussion_r650425078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/go-ethereum.nix b/pkgs/applications/blockchains/go-ethereum.nix
> @@ -1,9 +1,10 @@
> -{ lib, stdenv, buildGoModule, fetchFromGitHub, libobjc, IOKit }:
> +{ lib, stdenv, buildGoModule, fetchFromGitHub, libobjc ? null, IOKit ? null }:

```suggestion
{ lib, stdenv, buildGoModule, fetchFromGitHub, libobjc, IOKit }:
```
If this throws an error it is packaged incorrectly and does not work on Darwin. Did you inherit the packages correct?
