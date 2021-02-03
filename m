From: "timothee-haudebourg" <timothee-haudebourg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package DaVinci Resolve
Date: Wed, 03 Feb 2021 13:08:41 +0000
Message-ID: <94032.c772494591@nixpkgs.nixlore.dev>
In-Reply-To: <94032@nixpkgs.nixlore.dev>
References: <94032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94032#issuecomment-772494591
X-GitHub-Login: timothee-haudebourg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I'm fairly new to NixOS so I don't know how to write a package. For now I'm doing it "by hand". I just have a nix file to setup a shell with all the dependencies:
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs; mkShell {
	buildInputs = [
		libGLU
		libGL
		xorg.libXxf86vm
		xorg.libSM
		xorg.libXext
		xorg.libICE
		xorg.libX11
		xorg.xkeyboardconfig
		freetype
		libxml2
		librsvg
		libuuid
		expat
		alsaLib
		libtool
		bzip2
		ocl-icd
		stdenv.cc.cc.lib
	];
	
	QT_XKB_CONFIG_ROOT="${xorg.xkeyboardconfig}/share/X11/xkb";
}
```
I also use the result of the following expression to configure the RPATH (I'm not patching, I'm using the `LD_LIBRARY_PATH` variable):
```nix
with pkgs; lib.makeLibraryPath [ libGLU libGL xorg.libXxf86vm xorg.libSM xorg.libXext xorg.libICE xorg.libX11 freetype libxml2 librsvg libuuid expat alsaLib libtool bzip2 ocl-icd stdenv.cc.cc.lib ]
```
This gives my an environment in which I can patch and execute `resolve` after extracting it from the `.run` file using `bsdtar` (which is provided by the `libarchive` package).
