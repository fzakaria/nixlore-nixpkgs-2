From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/applications: rename name to pname&version part 1
Date: Sun, 07 Nov 2021 10:50:41 +0000
Message-ID: <144949.rc744238712@nixpkgs.nixlore.dev>
In-Reply-To: <144949.rc744182008@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev> <144949.rc744182008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949#discussion_r744238712
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/twmn/default.nix b/pkgs/applications/misc/twmn/default.nix
> @@ -1,7 +1,8 @@
>  { lib, mkDerivation, fetchFromGitHub, qtbase, qtx11extras, qmake, pkg-config, boost }:
>  
>  mkDerivation {
> -  name = "twmn-git-2018-10-01";
> +  pname = "twmn-git";
> +  version = "2018-10-01";

```suggestion
  pname = "twmn";
  version = "unstable-2018-10-01";
```
The `-git` is from [ages ago](https://github.com/NixOS/nixpkgs/commit/6cd330b3e7034ad99d9d0930249362677d7f7009), [current practice](https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming) is `unstable` in the name ([location is debatable](https://github.com/NixOS/nixpkgs/issues/68518) but `version = "unstable-..."` is the most widespread way rn).
