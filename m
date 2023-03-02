From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Thu, 02 Mar 2023 22:12:50 +0000
Message-ID: <218265.rc1123782467@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1123001602@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1123001602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123782467
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -99,10 +99,12 @@
>  
>  , disabledTestPaths ? []
>  
> +# Allow passing in a custom stdenv to buildPython*
> +, stdenv ? python.stdenv

Well, I checked and sure enough, overriding `buildPythonPackage` wasn't necessary. Reverted. Just `icu`, and it still works
