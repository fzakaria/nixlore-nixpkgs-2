From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Thu, 31 Dec 2020 22:16:59 +0000
Message-ID: <105877.rc550698896@nixpkgs.nixlore.dev>
In-Reply-To: <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r550698896
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/QuickChick/default.nix b/pkgs/development/coq-modules/QuickChick/default.nix
> @@ -1,96 +1,46 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "QuickChick";
> -    repo = "QuickChick";
> -    inherit (param) rev sha256;
> -  };
> -
> -  preConfigure = stdenv.lib.optionalString recent
> +{ stdenv, lib, mkCoqDerivation, coq, ssreflect, coq-ext-lib, simple-io }:

```suggestion
{ lib, mkCoqDerivation, coq, ssreflect, coq-ext-lib, simple-io }:
```
