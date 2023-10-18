From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:14:39 +0000
Message-ID: <228099.rc1364484063@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.b863e2cab811@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.b863e2cab811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1364484063
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/youseedee/default.nix b/pkgs/development/python-modules/youseedee/default.nix
> @@ -13,13 +14,26 @@ buildPythonPackage rec {
>      hash = "sha256-fdI4CBUSMbdKW0qg4y22wjWI6bhotgDkQdFMc9X00as=";
>    };
>  
> +  patches = [
> +    ./0001-use-packaged-unicode-data.patch

1. Add a comment near the patch, and squash this commit to the 
2. Instead of the `substituteInPlace` used in `preBuild`, use the Nix function `substituteAll`.
3. Squash this commit to the previous, `init` commit.
