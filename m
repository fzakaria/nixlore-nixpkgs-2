From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to avoid python packages conflicts when changing stdenv?
Date: Mon, 22 Mar 2021 11:10:45 +0000
Message-ID: <117065.c803979819@nixpkgs.nixlore.dev>
In-Reply-To: <117065@nixpkgs.nixlore.dev>
References: <117065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-803979819
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interpreter should be passed to itself, just as when overriding it for any other purpose. That way, the package set will actually use this modified Python.

```nix
mypython = let
  python = pkgs.python3.override {
    stdenv = pkgs.llvmPackages_latest.stdenv
    self = python;
  };
in python;
```

Note however that `stdenv` is often passed in as an additional argument, because some checks may be done in the package expression. It is also used for non-Python packages such as hooks, which I think is the cause of the collision. Overriding the `stdenv` like the above will not make `stdenv` be correct there. In that case, `pkgs` should be updated as well. In order to avoid rebuilding `pkgs` with `stdenv`, you could do a 

```nix
mypython = let
  stdenv = pkgs.llvmPackages_latest.stdenv;
  python = pkgs.python3.override {
    inherit stdenv;
    self = python;
    pkgs = pkgs // { inherit stdenv; };
  };
in python;
```

That should get you further. Note, however, this will still fail in case of cross-compilation.

(Haven't tested any of these expressions)
