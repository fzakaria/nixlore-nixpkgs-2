From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "pyre: remove"
Date: Tue, 30 Mar 2021 08:01:05 +0000
Message-ID: <118014.rc603870221@nixpkgs.nixlore.dev>
In-Reply-To: <118014.patch.6116627d28d3@nixpkgs.nixlore.dev>
References: <118014@nixpkgs.nixlore.dev> <118014.patch.6116627d28d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118014#discussion_r603870221
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyre/default.nix b/pkgs/development/tools/pyre/default.nix
> @@ -0,0 +1,137 @@
> +{ lib, stdenv, fetchFromGitHub, ocamlPackages, writeScript
> +, dune_1, python3, rsync, buck, watchman, sqlite }:
> +let
> +  # Manually set version - the setup script requires
> +  # hg and git + keeping the .git directory around.
> +  pyre-version = "0.0.22";  # also change typeshed revision below with $pyre-src/.typeshed-version
> +  pyre-src = fetchFromGitHub {

```suggestion
  version = "0.0.22";  # also change typeshed revision below with $pyre-src/.typeshed-version
  src = fetchFromGitHub {
```
