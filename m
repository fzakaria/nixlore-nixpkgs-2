From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.aiomysql: unbreak build
Date: Sat, 26 Dec 2020 20:05:14 +0000
Message-ID: <107656.rc549026574@nixpkgs.nixlore.dev>
In-Reply-To: <107656.rc549026243@nixpkgs.nixlore.dev>
References: <107656@nixpkgs.nixlore.dev> <107656.rc549026243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107656#discussion_r549026574
X-GitHub-Login: rmcgibbo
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

Unless I'm misunderstanding how `substituteInPlace` works, this won't work. `"PyMySQL>=0.9,<=0.9.3"` is currently in the file and needs to be removed. This change will just cause it to fail to match.
