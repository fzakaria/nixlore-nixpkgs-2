From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avro-cpp: 1.8.2 -> 1.10.2
Date: Mon, 21 Feb 2022 11:12:17 +0000
Message-ID: <129416.c1046762125@nixpkgs.nixlore.dev>
In-Reply-To: <129416@nixpkgs.nixlore.dev>
References: <129416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129416#issuecomment-1046762125
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The direct dependencies build fine:
```
3 packages built:
avro-cpp kcat libserdes
```
The `irods` package doesn’t build on master (on Linux?) at all, with or without this update:
```
at pkgs/development/libraries/boost/generic.nix:35:1:

           34| # Boost <1.69 can't be built on linux with clang >8, because pth was removed
           35| assert with lib; ((stdenv.isLinux && toolset == "clang" && !(versionOlder stdenv.cc.version "8.0.0")) -> !(versionOlder version "1.69"));
             | ^
           36|
```
