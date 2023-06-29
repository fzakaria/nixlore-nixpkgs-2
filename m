From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylddwrap: patch to use ldd from stdenv.cc.bintools.libc_bin
Date: Thu, 29 Jun 2023 11:56:08 +0000
Message-ID: <240374.rc1246519779@nixpkgs.nixlore.dev>
In-Reply-To: <240374.patch.227b6381633f@nixpkgs.nixlore.dev>
References: <240374@nixpkgs.nixlore.dev> <240374.patch.227b6381633f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240374#discussion_r1246519779
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylddwrap/default.nix b/pkgs/development/python-modules/pylddwrap/default.nix
> @@ -47,5 +56,8 @@ buildPythonPackage rec {
>      changelog = "https://github.com/Parquery/pylddwrap/blob/v${version}/CHANGELOG.rst";
>      license = licenses.mit;
>      maintainers = with maintainers; [ thiagokokada ];
> +    # should work in any Unix platform that uses glibc, except for darwin
> +    # since it has its own tool (`otool`)
> +    badPlatforms = with platforms; [ darwin ];

Using `badPlatforms` instead of `broken` here, since this is never supposed to work in macOS.
