From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Python: rename internal parameters related to splicing and fix splicing
Date: Sat, 28 Nov 2020 15:45:52 +0000
Message-ID: <105155.rc532053580@nixpkgs.nixlore.dev>
In-Reply-To: <105155.rc532052049@nixpkgs.nixlore.dev>
References: <105155@nixpkgs.nixlore.dev> <105155.rc532052049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105155#discussion_r532053580
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -99,7 +99,8 @@ with pkgs;
>          inherit sourceVersion;
>          pythonAtLeast = lib.versionAtLeast pythonVersion;
>          pythonOlder = lib.versionOlder pythonVersion;
> -        inherit hasDistutilsCxxPatch pythonForBuild;
> +        inherit hasDistutilsCxxPatch;
> +        pythonForBuild = pythonPackagesBuildHost;

`pythonForBuild` is a derivation, and `pkgs` is the Python package set it comes with.
