From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagstamon: 3.2.1 -> 3.8.0
Date: Thu, 07 Apr 2022 18:30:21 +0000
Message-ID: <167512.rc845451001@nixpkgs.nixlore.dev>
In-Reply-To: <167512.patch.d997b0ab3537@nixpkgs.nixlore.dev>
References: <167512@nixpkgs.nixlore.dev> <167512.patch.d997b0ab3537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167512#discussion_r845451001
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nagstamon/default.nix b/pkgs/tools/misc/nagstamon/default.nix
> @@ -1,27 +1,47 @@
> -{ lib, fetchurl, pythonPackages }:
> +{ lib, fetchFromGitHub, python39Packages, wrapQtAppsHook }:

```suggestion
{ lib, fetchFromGitHub, python3Packages, wrapQtAppsHook }:
```

and then remove passing pythonPackages in `pkgs/top-level/all-packages.nix

```
  nagstamon = callPackage ../tools/misc/nagstamon {
    pythonPackages = python3Packages;
  };
```
