From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perceptualdiff broken on darwin
Date: Mon, 03 May 2021 02:54:26 +0000
Message-ID: <121550.c830995407@nixpkgs.nixlore.dev>
In-Reply-To: <121550@nixpkgs.nixlore.dev>
References: <121550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121550#issuecomment-830995407
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This difference is unexpected:
Working:
```
$ otool -L /nix/store/sk4v1p7s0vdafl1jb3f9dvcmjlra4ns1-perceptualdiff-2.1/bin/perceptualdiff
/nix/store/sk4v1p7s0vdafl1jb3f9dvcmjlra4ns1-perceptualdiff-2.1/bin/perceptualdiff:
	/nix/store/pmyayxmlajdabghlq3cj5qww7kqkabm7-libc++-7.1.0/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
```
Broken:
```
$ otool -L /nix/store/5mfx6pfilgs51djbnd2dqqy066x8z0jv-perceptualdiff-2.1/bin/perceptualdiff
/nix/store/5mfx6pfilgs51djbnd2dqqy066x8z0jv-perceptualdiff-2.1/bin/perceptualdiff:
	libfreeimage-3.19.0.dylib (compatibility version 0.0.0, current version 0.0.0)
	/nix/store/3ndhndpas5zaxpa63gldf2xgcd2skd3y-libc++-7.1.0/lib/libc++.1.0.dylib (compatibility version 1.0.0, current version 1.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1238.60.2)
```
