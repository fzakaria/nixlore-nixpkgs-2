From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easyabc: pin wxPython
Date: Fri, 04 Aug 2023 17:10:04 +0000
Message-ID: <243787.c1665934912@nixpkgs.nixlore.dev>
In-Reply-To: <243787@nixpkgs.nixlore.dev>
References: <243787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243787#issuecomment-1665934912
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should use
```nix
let
  python = python39.override {
    packageOverrides = self: super: {
      wxPython = ...
    };
  };
in python.buildPythonApplication ...
```
