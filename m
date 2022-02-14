From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] JAX ecosystem: `jaxlib` should never be in `propagatedBuildInputs`
Date: Mon, 14 Feb 2022 23:37:01 +0000
Message-ID: <156808.c1039684335@nixpkgs.nixlore.dev>
In-Reply-To: <156808@nixpkgs.nixlore.dev>
References: <156808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156808#issuecomment-1039684335
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * overriden packages do not get built, tested, and cached by hydra or cache.nixos.org

neither does the unfree jaxlibWithCuda



> * the JAX authors intentionally separated jax and jaxlib for just this reason so that users have the freedom to select which jaxlib version suits them best

And people easily get that freedom:
```nix
let
  python = python3.override {
    packageOverrides = self: super: {
      jaxlib = self.jaxlibWithCuda;
    };
  };
in python.pkgs.elegy
```
I suggest that this is put in the wiki instead of the current solution.
