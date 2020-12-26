From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.aiomysql: unbreak build
Date: Sat, 26 Dec 2020 20:01:17 +0000
Message-ID: <107656.rc549026243@nixpkgs.nixlore.dev>
In-Reply-To: <107656.patch.fde0f4ba42ad@nixpkgs.nixlore.dev>
References: <107656@nixpkgs.nixlore.dev> <107656.patch.fde0f4ba42ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107656#discussion_r549026243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiomysql/default.nix b/pkgs/development/python-modules/aiomysql/default.nix
> @@ -28,7 +28,7 @@ buildPythonPackage rec {
> 
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "PyMySQL>=0.9,<=0.9.2" "PyMySQL"
> +      --replace "PyMySQL>=0.9,<=0.9.3" "PyMySQL"

```suggestion
      --replace "PyMySQL>=0.9,<0.10.0" "PyMySQL"
```
Otherwise it breaks on the next version bump again.
