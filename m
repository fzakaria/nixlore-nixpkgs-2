From: "yvesf" <yvesf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix crosscompile pybind11
Date: Sat, 27 Aug 2022 20:17:16 +0000
Message-ID: <188226.rc956619646@nixpkgs.nixlore.dev>
In-Reply-To: <188226.rc956589881@nixpkgs.nixlore.dev>
References: <188226@nixpkgs.nixlore.dev> <188226.rc956589881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188226#discussion_r956619646
X-GitHub-Login: yvesf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -34,9 +34,9 @@ buildPythonPackage rec {
> [...]
>      "-DEIGEN3_INCLUDE_DIR=${lib.getDev eigen}/include/eigen3"
>      "-DBUILD_TESTING=on"
> -  ] ++ lib.optionals (python.isPy3k && !stdenv.cc.isClang) [
> -    "-DPYBIND11_CXX_STANDARD=-std=c++17"
> -  ];
> +    "-DPYTHON_EXECUTABLE:FILEPATH=${python.pythonForBuild.interpreter}"
> +  ] ++ lib.optional (python.isPy3k && !stdenv.cc.isClang)
> +       "-DPYBIND11_CXX_STANDARD=-std=c++17";

done (didn't use your suggestion because missing `;` in line 40).

Checked:
- `nix build  .#python39Packages.pybind11` (no change)
- `nix build  .#python38Packages.pybind11` (also ok)
- `nix build .#pkgsCross.aarch64-multiplatform.python39Packages.pybind11` (no change)
- `nix build .#pkgsCross.aarch64-multiplatform.python38Packages.pybind11` (also ok)
