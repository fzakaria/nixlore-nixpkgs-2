From: "nasyxx" <nasyxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to avoid python packages conflicts when changing stdenv?
Date: Tue, 23 Mar 2021 21:02:23 +0000
Message-ID: <117065.c805257626@nixpkgs.nixlore.dev>
In-Reply-To: <117065@nixpkgs.nixlore.dev>
References: <117065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-805257626
X-GitHub-Login: nasyxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but unfortunately, it not works.

I have tested it with:

when using this one:

```
mypython = let
  stdenv = pkgs.llvmPackages_latest.stdenv;
  interpreters = pkgs.pythonInterpreters.override {
    pkgs = pkgs // {inherit stdenv;};
  };
in interpreters.python38
```

It still builds with clang7 but the latest clang11.

If I override the python38 again:

```
mypython = let
  stdenv = pkgs.llvmPackages_latest.stdenv;
  interpreters = pkgs.pythonInterpreters.override {
    pkgs = pkgs // {inherit stdenv;};
  };
  py38 = interpreters.python38.override {
    self = py38;
    inherit stdenv;
  }
in py38
```

It conflicts again.
