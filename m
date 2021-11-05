From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Fri, 05 Nov 2021 17:02:35 +0000
Message-ID: <144761.rc743834969@nixpkgs.nixlore.dev>
In-Reply-To: <144761.patch.60d8f39f1c85@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev> <144761.patch.60d8f39f1c85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#discussion_r743834969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/google-compute-guest-configs/default.nix b/pkgs/tools/virtualization/google-compute-guest-configs/default.nix
> @@ -0,0 +1,58 @@
> +{ stdenv, lib, util-linux, fetchFromGitHub, bash, coreutils, ethtool, gnugrep, makeWrapper }:
> +let
> +  version = "20211028.00";
> +in stdenv.mkDerivation {
> +  inherit version;
> +  pname = "guest-configs";

```suggestion
{ stdenv, lib, util-linux, fetchFromGitHub, bash, coreutils, ethtool, gnugrep, makeWrapper }:

stdenv.mkDerivation rec {
  pname = "guest-configs";
  version = "20211028.00";
```
