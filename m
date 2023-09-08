From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ucrt64 mingw toolchain.
Date: Fri, 08 Sep 2023 03:13:30 +0000
Message-ID: <253939.c1711016572@nixpkgs.nixlore.dev>
In-Reply-To: <253939@nixpkgs.nixlore.dev>
References: <253939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253939#issuecomment-1711016572
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ strings $(nix build -f . pkgs.pkgsCross.ucrt64.hello --no-
link --print-out-paths)/bin/hello.exe | grep '\.dll'
Winsock.dll version out of range
KERNEL32.dll
api-ms-win-crt-convert-l1-1-0.dll
api-ms-win-crt-environment-l1-1-0.dll
api-ms-win-crt-filesystem-l1-1-0.dll
api-ms-win-crt-heap-l1-1-0.dll
api-ms-win-crt-locale-l1-1-0.dll
api-ms-win-crt-math-l1-1-0.dll
api-ms-win-crt-private-l1-1-0.dll
api-ms-win-crt-runtime-l1-1-0.dll
api-ms-win-crt-stdio-l1-1-0.dll
api-ms-win-crt-string-l1-1-0.dll
api-ms-win-crt-time-l1-1-0.dll
```
vs
```
$ strings $(nix build -f . pkgs.pkgsCross.mingwW64.hello --n
o-link --print-out-paths)/bin/hello.exe | grep '\.dll'
Winsock.dll version out of range
KERNEL32.dll
msvcrt.dll
```
