From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.datrie: add build dependencies and improve derivation
Date: Tue, 08 Aug 2023 11:52:40 +0000
Message-ID: <247306.rc1287007890@nixpkgs.nixlore.dev>
In-Reply-To: <247306.rc1285167833@nixpkgs.nixlore.dev>
References: <247306@nixpkgs.nixlore.dev> <247306.rc1285167833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247306#discussion_r1287007890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datrie/default.nix b/pkgs/development/python-modules/datrie/default.nix
> @@ -17,17 +19,24 @@ buildPythonPackage rec {
>      hash = "sha256-UlsI9jjVz2EV32zNgY5aASmM0jCy2skcj/LmSZ0Ydl0=";
>    };
>  
> +  patches = [

The normal approach to remove a dependency in the python ecosystem is to use subtituteInPlace or sed. Patching is because of the merge conflicts to be avoided.

tjni is doing work on the python infrastructure itself and fixing packages which would be broken after some core refactors. The specific changes are split out into smaller PRs to be more reviewable. So it is not required to add him here to the maintainer list of this package and IMO wouldn't make that much sense since this is likely the only change in the near future.
