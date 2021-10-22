From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gnome2.ORBit2: explicitly disable build parallelism due to missing depends
Date: Fri, 22 Oct 2021 21:38:49 +0000
Message-ID: <142605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142605
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parallel build fails due to missing internal library dependency:
```
   libtool --tag=CC   --mode=link gcc ... -o orbit-name-server-2 ...
   ld: cannot find libname-server-2.a: No such file or directory
```
It happens because orbit-name-server-2 should have libname-server-2.a
in _DEPENDENCIES but does not. Instead of fixing it and regenerating
Makefile.in let's just disable parallel build.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142605
base-commit: 35b01e8b42ffe52370dad78467dbf177bc95aafb
