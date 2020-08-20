From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helm: fails to start with MESA errors
Date: Thu, 20 Aug 2020 09:47:04 +0000
Message-ID: <95806.c677496416@nixpkgs.nixlore.dev>
In-Reply-To: <95806@nixpkgs.nixlore.dev>
References: <95806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95806#issuecomment-677496416
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I had another look and this might indeed be a problem with Nixpkgs since we still build `helm` with GCC 8 while GCC 9 is the default:
```nix
  helm = callPackage ../applications/audio/helm {
    stdenv = gcc8Stdenv;
  };
```
Details
```console
$ # Helm loads libstdc++ though GCC 8:
$ strings /nix/store/gp8q4g5q5gd9rn75ghmzgykgx3wx82lz-gcc-8.4.0-lib/lib/libstdc++.so.6 | grep GLIBC
GLIBCXX_3.4
GLIBCXX_3.4.1
GLIBCXX_3.4.2
GLIBCXX_3.4.3
GLIBCXX_3.4.4
GLIBCXX_3.4.5
GLIBCXX_3.4.6
GLIBCXX_3.4.7
GLIBCXX_3.4.8
GLIBCXX_3.4.9
GLIBCXX_3.4.10
GLIBCXX_3.4.11
GLIBCXX_3.4.12
GLIBCXX_3.4.13
GLIBCXX_3.4.14
GLIBCXX_3.4.15
GLIBCXX_3.4.16
GLIBCXX_3.4.17
GLIBCXX_3.4.18
GLIBCXX_3.4.19
GLIBCXX_3.4.20
GLIBCXX_3.4.21
GLIBCXX_3.4.22
GLIBCXX_3.4.23
GLIBCXX_3.4.24
GLIBCXX_3.4.25
GLIBC_2.2.5
GLIBC_2.3
GLIBC_2.14
GLIBC_2.18
GLIBC_2.16
GLIBC_2.17
GLIBC_2.3.2
GLIBCXX_DEBUG_MESSAGE_LENGTH
$ # While iris would load libstdc++ from GCC 9:
$ strings /nix/store/v589pqjhvxrj73g3r0xb41yr84z5pwb7-gcc-9.3.0-lib/lib/libstdc++.so.6 | grep GLIBC
GLIBCXX_3.4
GLIBCXX_3.4.1
GLIBCXX_3.4.2
GLIBCXX_3.4.3
GLIBCXX_3.4.4
GLIBCXX_3.4.5
GLIBCXX_3.4.6
GLIBCXX_3.4.7
GLIBCXX_3.4.8
GLIBCXX_3.4.9
GLIBCXX_3.4.10
GLIBCXX_3.4.11
GLIBCXX_3.4.12
GLIBCXX_3.4.13
GLIBCXX_3.4.14
GLIBCXX_3.4.15
GLIBCXX_3.4.16
GLIBCXX_3.4.17
GLIBCXX_3.4.18
GLIBCXX_3.4.19
GLIBCXX_3.4.20
GLIBCXX_3.4.21
GLIBCXX_3.4.22
GLIBCXX_3.4.23
GLIBCXX_3.4.24
GLIBCXX_3.4.25
GLIBCXX_3.4.26
GLIBCXX_3.4.27
GLIBCXX_3.4.28
GLIBC_2.2.5
GLIBC_2.3
GLIBC_2.14
GLIBC_2.6
GLIBC_2.4
GLIBC_2.18
GLIBC_2.16
GLIBC_2.17
GLIBC_2.3.2
GLIBCXX_DEBUG_MESSAGE_LENGTH
```
If Helm can be built with GCC 9 that should fix the crash in theory.
cc @magnetophon (maintainer)

**Edit**: Oh and the only dependency on `GLIBCXX_3.4.26` is actually through `/nix/store/h9k66011q5lakgl67prkknxrbx33rr38-llvm-9.0.1-lib/lib/libLLVM-9.so` like the error says:
```
        /nix/store/h9k66011q5lakgl67prkknxrbx33rr38-llvm-9.0.1-lib/lib/libLLVM-9.so:
                [...]
                libstdc++.so.6 (GLIBCXX_3.4.26) => /nix/store/v589pqjhvxrj73g3r0xb41yr84z5pwb7-gcc-9.3.0-lib/lib/libstdc++.so.6
```
And AFAIK (#93946) `/nix/store/hwqrkli3j96kfb0vjm7a3rxx7vz7ns5b-mesa-20.1.4-drivers/lib/dri/iris_dri.so` should actually only load `libLLVM-9.so` to try to read its build ID as fallback for the shader cache invalidation.
