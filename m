From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb: 4.0, 4.2, 4.4 and 5.0 broken at master
Date: Sun, 08 May 2022 20:11:34 +0000
Message-ID: <171928.c1120480217@nixpkgs.nixlore.dev>
In-Reply-To: <171928@nixpkgs.nixlore.dev>
References: <171928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171928#issuecomment-1120480217
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting note on `openssl` library:
https://github.com/mongodb/mongo/blob/master/SConstruct#L4043

As a test, try to lock `stdenv = gcc10Stdenv;`.


At `pkgs/top-level/all-packages.nix`:
```
  mongodb-5_0 = callPackage ../servers/nosql/mongodb/5.0.nix {
    sasl = cyrus_sasl;
    boost = boost17x.override { enableShared = false; };
    inherit (darwin) cctools;
    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
    ###
    stdenv = gcc10Stdenv;
    ###
  };
```

At `pkgs/servers/nosql/mongodb/5.0.nix`:
```
  buildMongoDB = callPackage ./mongodb.nix {
    inherit sasl boost Security CoreFoundation cctools stdenv;
  };
```
Add `stdenv` there. ^
If only added to top level, wouldn't work.

My host is under powered to build mongodb. So I don't know if this works.
Leave feedback if you can build it. (Also I'm curious to know if it works or not.)
