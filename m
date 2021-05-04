From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Tue, 04 May 2021 13:29:15 +0000
Message-ID: <121546.c831942100@nixpkgs.nixlore.dev>
In-Reply-To: <121546@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#issuecomment-831942100
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Firebird 3 for aarch64

Firebird maintainer expects Firebird 3 to build for aarch64. As long as FB3 should not be built in c+11 mode, it requires c++03.
He suggested to use: `(CXXFLAGS=-std=gnu++03)`

Attempts made (All without success):

1)
```
  preBuild = ''buildFlagsArray+=( "CXXFLAGS=-std=gnu++03" )''
```
2)
```
  NIX_CXXFLAGS_COMPILE = "-std=gnu++03";
```
3)
```
  NIX_CFLAGS_COMPILE = "-std=gnu++03";
```
4)
```
  NIX_CXXFLAGS_COMPILE = "-std=gnu++03";
  NIX_CFLAGS_COMPILE = "-std=gnu++03";
```
5)
```
  CMAKE_CXX_FLAGS =  "-std=gnu++03";
```

Any suggestion on how to build FB3 package for aarch64 with flag `-std=gnu++03`?


Maybe I should be using a different, like:
`{ stdenv = gcc5Stdenv; }`
`{ stdenv = pkgs.gcc10Stdenv }`

I'd prefer having this PR merged despite Firebird 3 for aarch64 being unsolved. If it ever gets solved, a new PR can be made.
