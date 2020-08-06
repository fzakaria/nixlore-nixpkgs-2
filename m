From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ledger 3.2.1 fails to build on Darwin
Date: Thu, 06 Aug 2020 02:21:56 +0000
Message-ID: <94755.c669644045@nixpkgs.nixlore.dev>
In-Reply-To: <94755@nixpkgs.nixlore.dev>
References: <94755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94755#issuecomment-669644045
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I don't need to work around it particularly, more interested in identifying a fix. I think the issue is that it's somehow picking up the system python:

```
-- Found Python: /System/Library/Frameworks/Python.framework/Versions/2.7/bin/python2.7
```

so probably some of the `cmake` handling is broken, and indeed there are a few suspicious portions in the output I pasted, e.g.
```
fixing cmake files...
grep: Invalid range end
```
and subsequently:
```
CMake Warning (dev) at /nix/store/039xvnxlvkz45miz3p8yvm3kj2jbkp84-cmake-3.18.0/share/cmake-3.18/Modules/FindPython/Support.cmake:1211 (message):
  FindPython: last: invalid value for 'CMAKE_FIND_FRAMEWORK'.  'FIRST',
  'LAST' or 'NEVER' expected.  'FIRST' will be used instead.
Call Stack (most recent call first):
  /nix/store/039xvnxlvkz45miz3p8yvm3kj2jbkp84-cmake-3.18.0/share/cmake-3.18/Modules/FindPython.cmake:415 (include)
  CMakeLists.txt:61 (find_package)
```
