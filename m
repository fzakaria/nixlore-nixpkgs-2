From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages: Improve unsupported throws
Date: Mon, 13 Feb 2023 01:58:06 +0000
Message-ID: <215721.rc1103930201@nixpkgs.nixlore.dev>
In-Reply-To: <215721.rc1103692316@nixpkgs.nixlore.dev>
References: <215721@nixpkgs.nixlore.dev> <215721.rc1103692316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215721#discussion_r1103930201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/debugpy/default.nix b/pkgs/development/python-modules/debugpy/default.nix
> @@ -66,7 +66,7 @@ buildPythonPackage rec {
>        "x86_64-darwin"  = "-std=c++11 -lc -D_REENTRANT -dynamiclib -o attach_x86_64.dylib";
>        "i686-darwin"    = "-std=c++11 -lc -D_REENTRANT -dynamiclib -o attach_x86.dylib";
>        "aarch64-darwin" = "-std=c++11 -lc -D_REENTRANT -dynamiclib -o attach_arm64.dylib";
> -    }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")}
> +    }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system} for package ${pname}")}

python's disable in python-packages is rather dirty and if we remove the or here we error with a syntax error when the platform is not supported.
