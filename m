From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] qt6: init at 6.2.0
Date: Thu, 25 Nov 2021 19:24:44 +0000
Message-ID: <141883.rc757098005@nixpkgs.nixlore.dev>
In-Reply-To: <141883.rc756809020@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev> <141883.rc756809020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883#discussion_r757098005
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qmake2cmake.nix b/pkgs/development/libraries/qt-6/modules/qmake2cmake.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "qmake2cmake";
> +  inherit (srcs.qtbase) src version;
> +  sourceRoot = "qtbase-everywhere-src-${version}/util/cmake";
> +
> +  propagatedBuildInputs =
> +    (with python3Packages; [ pyparsing portalocker sympy pytest ])

done. ~~`sympy pytest` are test deps~~ only pytest
