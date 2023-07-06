From: "AtnNn" <AtnNn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Thu, 06 Jul 2023 06:13:10 +0000
Message-ID: <204303.c1623053845@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1623053845
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some sort of deep pattern matching in the nix language would help with this

I've experimented with a similar approach that doesn't require changes to the Nix language. In https://github.com/NixOS/nixpkgs/compare/master...AtnNn:nixpkgs:deepcall `callPackage` looks for parameters that contain `'` and "replaces" it with `.`. So packages can take as arguments `llvmPackages'bintools`, `pkgsBuildHost'nodejs`, `perlPackages'CGIFast`, `targetPackages'stdenv'cc`, `xorg'libX11`, `python3Packages'docutils`, `gst_all_1'gstreamer`, `unixODBCDrivers'mariadb`, etc.
