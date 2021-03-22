From: "nasyxx" <nasyxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to avoid python packages conflicts when changing stdenv?
Date: Mon, 22 Mar 2021 17:46:24 +0000
Message-ID: <117065.c804265457@nixpkgs.nixlore.dev>
In-Reply-To: <117065@nixpkgs.nixlore.dev>
References: <117065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-804265457
X-GitHub-Login: nasyxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

But `cpython/default.nix` doesn't have the `pkgs` argument.

It has

```
  , packageOverrides ? (self: super: {})
  , pkgsBuildBuild
  , pkgsBuildHost
  , pkgsBuildTarget
  , pkgsHostHost
  , pkgsTargetTarget
```

Should I change one of them?

Also, change 

```
mypython = pkgs.python3.override {
  stdenv = pkgs.llvmPackages_latest.stdenv;
  self = mypython;
}
```

to the let expression, 

```
mypython = let
  python = pkgs.python3.override {
    stdenv = pkgs.llvmPackages_latest.stdenv;
    self = python;
  };
in python;
```

seems the same.
