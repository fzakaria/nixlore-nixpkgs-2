From: "sOfTheApes" <sOfTheApes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Moondust-Project
Date: Mon, 07 Aug 2023 04:34:22 +0000
Message-ID: <247649.c1667170156@nixpkgs.nixlore.dev>
In-Reply-To: <247649@nixpkgs.nixlore.dev>
References: <247649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247649#issuecomment-1667170156
X-GitHub-Login: sOfTheApes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A (bad) attempt at packaging this software is below:
```
{pkgs ? import <nixpkgs> { system = builtins.currentSystem;}}:
pkgs.stdenv.mkDerivation rec {
	pname = "Moondust-Project";
	version  = "master";
	src = pkgs.fetchFromGitHub {
		owner = "WohlSoft";
		repo = "Moondust-Project";
		rev = "5bd3a15b209f71a5d3e90537a0f5d9629b40f409";
		sha256 = "sha256-L84jxpIIWFcTrxV2z72u3zjaq4vL3VrKpfocP85zxtA=";
		fetchSubmodules = true;
	};
	dontUseCmakeConfigure = true;
	buildInputs = with pkgs; [ gcc gnat libGLU cmake ];
	buildPhase = ''
		cp ${pkgs.writeScript "p" "QT_PATH='${pkgs.qt6.full}/bin/;QT_LIB_PATH='$pkgs.{qt6.full}/lib/';QMake='qmake';LRelease='lrelease';flag_cmake_static_qt=true"} _paths.sh
		sed -i '495,499d' build.sh # remove the [[ "$(which cmake)" == "" ]] block
		patchShebangs build.sh; chmod u+x build.sh && ./build.sh no-pause
	'';
	installPhase = ''mkdir $out; cp -r * $out'';
}
```
