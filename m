From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: _moveLib64 error: rmdir: failed to remove $out/lib64: Directory not empty
Date: Tue, 31 Jan 2023 20:43:41 +0000
Message-ID: <213843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213843
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the error is intended behavior
but we should print a more verbose error message
and we should automatically handle the trivial case (same file in lib64 and lib)

example:
libdwarf.a already exists in $out/lib
so `mv --no-clobber` will not move libdwarf.a, so `rmdir` fails

> moving /nix/store/iqdpknsdr4a09fnfpy39nxgs1zfkywxq-libdwarf-0.5.0/lib64/* to /nix/store/iqdpknsdr4a09fnfpy39nxgs1zfkywxq-libdwarf-0.5.0/lib
> rmdir: failed to remove '/nix/store/iqdpknsdr4a09fnfpy39nxgs1zfkywxq-libdwarf-0.5.0/lib64': Directory not empty

failing expression

libdwarf_0_5.nix
```nix
{ lib
, stdenv
, fetchFromGitHub
, cmake
}:

stdenv.mkDerivation rec {
  pname = "libdwarf";
  version = "0.5.0";

  src = fetchFromGitHub {
    owner = "davea42";
    repo = "libdwarf-code";
    rev = "v${version}";
    sha256 = "sha256-wqI4TxEZTDbkuK2hnfBXMqEFpEOshzds390aY3qXT58=";
  };

  nativeBuildInputs = [
    cmake
  ];

  /* fix
  preFixup = ''
    echo removing duplicate library file
    rm -v $prefix/lib64/libdwarf.a
  '';
  */

  # debug: pkgs/build-support/setup-hooks/move-lib64.sh
  # moving /nix/store/j9a6rj53wb0kdzhgca5dbpdprg6y4pzw-libdwarf-0.5.0/lib64/* to /nix/store/j9a6rj53wb0kdzhgca5dbpdprg6y4pzw-libdwarf-0.5.0/lib
  # rmdir: failed to remove '/nix/store/j9a6rj53wb0kdzhgca5dbpdprg6y4pzw-libdwarf-0.5.0/lib64': Directory not empty
  preInstall = ''
    _moveLib64() {
        if [ "''${dontMoveLib64-}" = 1 ]; then return; fi
        if [ ! -e "$prefix/lib64" -o -L "$prefix/lib64" ]; then return; fi
        echo "moving $prefix/lib64/* to $prefix/lib"
        (set -x; ls -Al $prefix/lib) # debug
        (set -x; ls -Al $prefix/lib64) # debug
        mkdir -p $prefix/lib
        shopt -s dotglob
        for i in $prefix/lib64/*; do
            mv --no-clobber "$i" $prefix/lib
        done
        shopt -u dotglob
        (set -x; ls -Al $prefix/lib; sha256sum $prefix/lib/libdwarf.a) # debug
        (set -x; ls -Al $prefix/lib64; sha256sum $prefix/lib64/libdwarf.a) # debug
        rmdir $prefix/lib64
        ln -s lib $prefix/lib64
    }
  '';

  cmakeFlags = [
    #"-DBUILD_DWARFGEN=ON" # build dwarfgen
    #"-DBUILD_DWARFEXAMPLE=ON" # build dwarfexample
  ];

  meta = with lib; {
    description = "library for the DWARF Debugging Information Format";
    homepage = "https://github.com/davea42/libdwarf-code";
    license = licenses.lgpl2;
    maintainers = with maintainers; [ milahu ];
    platforms = platforms.unix;
  };
}
```
[cmake](https://github.com/davea42/libdwarf-code/blob/v0.5.0/CMakeLists.txt) builds the static library `libdwarf.a` with
```cmake
if(BUILD_NON_SHARED)
	set(DWARF_TARGETS dwarf-static)
	set(DWARF_TYPES STATIC)
	set(dwarf-target dwarf-static)
	set(DWARFP_TARGETS dwarfp-static)
	set(DWARFP_TYPES STATIC)
	set(dwarfp-target dwarfp-static)
endif()
```
debug output
```
moving /nix/store/lnyks888b747s1nzd630wwqk0wfpx310-libdwarf-0.5.0/lib64/* to /nix/store/lnyks888b747s1nzd630wwqk0wfpx310-libdwarf-0.5.0/lib
++ ls -Al /nix/store/lnyks888b747s1nzd630wwqk0wfpx310-libdwarf-0.5.0/lib
total 992
drwxr-xr-x 3 nixbld nixbld    4096 Jan 31 20:39 cmake
-rw-r--r-- 1 nixbld nixbld 1011654 Jan 31 20:39 libdwarf.a
++ ls -Al /nix/store/lnyks888b747s1nzd630wwqk0wfpx310-libdwarf-0.5.0/lib64
total 1004
-rw-r--r-- 1 nixbld nixbld   12923 Jan  1  1970 dwarfdump.conf
-rw-r--r-- 1 nixbld nixbld 1011654 Jan 31 20:39 libdwarf.a
++ ls -Al /nix/store/lnyks888b747s1nzd630wwqk0wfpx310-libdwarf-0.5.0/lib
total 1008
drwxr-xr-x 3 nixbld nixbld    4096 Jan 31 20:39 cmake
-rw-r--r-- 1 nixbld nixbld   12923 Jan  1  1970 dwarfdump.conf
-rw-r--r-- 1 nixbld nixbld 1011654 Jan 31 20:39 libdwarf.a
++ sha256sum /nix/store/lnyks888b747s1nzd630wwqk0wfpx310-libdwarf-0.5.0/lib/libdwarf.a
77bcfeab554e6771e6ac41f8bebd44dbc1ed13c6f4d139fb21e9bfecb2ad217d  /nix/store/lnyks888b747s1nzd630wwqk0wfpx310-libdwarf-0.5.0/lib/libdwarf.a
++ ls -Al /nix/store/lnyks888b747s1nzd630wwqk0wfpx310-libdwarf-0.5.0/lib64
total 988
-rw-r--r-- 1 nixbld nixbld 1011654 Jan 31 20:39 libdwarf.a
++ sha256sum /nix/store/lnyks888b747s1nzd630wwqk0wfpx310-libdwarf-0.5.0/lib64/libdwarf.a
77bcfeab554e6771e6ac41f8bebd44dbc1ed13c6f4d139fb21e9bfecb2ad217d  /nix/store/lnyks888b747s1nzd630wwqk0wfpx310-libdwarf-0.5.0/lib64/libdwarf.a
rmdir: failed to remove '/nix/store/lnyks888b747s1nzd630wwqk0wfpx310-libdwarf-0.5.0/lib64': Directory not empty
```
checksums are equal, so nix should remove the lib64 file
```
77bcfeab554e6771e6ac41f8bebd44dbc1ed13c6f4d139fb21e9bfecb2ad217d  /nix/store/lnyks888b747s1nzd630wwqk0wfpx310-libdwarf-0.5.0/lib/libdwarf.a
77bcfeab554e6771e6ac41f8bebd44dbc1ed13c6f4d139fb21e9bfecb2ad217d  /nix/store/lnyks888b747s1nzd630wwqk0wfpx310-libdwarf-0.5.0/lib64/libdwarf.a
```
source

https://github.com/NixOS/nixpkgs/blob/6e1b43747afb6fbdc3cf6d03c0cd67a195e92fe9/pkgs/build-support/setup-hooks/move-lib64.sh#L10-L22

git blame: @vcunat

8e44ae5bd4489c1c8342b43687e7026b2e521b21

> stdenv lib64-moving: fail instead of overwriting
>
> Silent overwriting is dangerous and it bit us straightaway on gcc_multi.
> https://github.com/NixOS/nixpkgs/commit/51f1b4ec48d5

so this intended behavior ...

but we should print a more verbose error:
which files were not moved?
are the files equal or different? (if equal, nix can remove the file in lib64/)
how can the user fix the error? (manually move/delete files in preFixup)
is there a standard file extension? something like `libdwarf.64.a`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213843
