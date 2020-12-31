From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Thu, 31 Dec 2020 22:20:53 +0000
Message-ID: <105877.rc550699321@nixpkgs.nixlore.dev>
In-Reply-To: <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.patch.90b7ca268557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r550699321
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/bignums/default.nix b/pkgs/development/coq-modules/bignums/default.nix
> @@ -1,64 +1,25 @@
> [...]
> -    license = licenses.lgpl2;
> -    platforms = coq.meta.platforms;
> -  };
> -
> -  passthru = {
> -    compatibleCoqVersions = v: builtins.hasAttr v params;
> -  };
> +{ stdenv, lib, mkCoqDerivation, coq, version ? null }:

```suggestion
{ lib, mkCoqDerivation, coq, version ? null }:
```
