From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goku: 0.3.6 -> 0.3.11
Date: Thu, 05 Aug 2021 14:23:33 +0000
Message-ID: <122240.rc683502372@nixpkgs.nixlore.dev>
In-Reply-To: <122240.patch.5a2e3109d05d@nixpkgs.nixlore.dev>
References: <122240@nixpkgs.nixlore.dev> <122240.patch.5a2e3109d05d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122240#discussion_r683502372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/goku/default.nix b/pkgs/os-specific/darwin/goku/default.nix
> @@ -1,29 +1,54 @@
> -{lib, stdenv, fetchurl }:
> +{ lib, stdenv, pkgs, fetchFromGitHub, graalvm, clojure, joker,
> +  watchexec, runtimeShell, Foundation, zlib }:
>  
> -stdenv.mkDerivation rec {
> +let cljdeps = import ./goku.deps.nix { inherit pkgs; };

```suggestion
let cljdeps = import ./goku.deps.nix { inherit lib fetchMavenArtifact; };
```
