From: "trevorcook" <trevorcook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add an "addPackages" utility to python buildEnv
Date: Wed, 09 Sep 2020 14:48:12 +0000
Message-ID: <97467.c689612277@nixpkgs.nixlore.dev>
In-Reply-To: <97467@nixpkgs.nixlore.dev>
References: <97467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97467#issuecomment-689612277
X-GitHub-Login: trevorcook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks FRidh for reviewing this and for the alternative. I've tried for a few hours to provide a low code-impact replacement based on your suggestion, but what I am coming up with seems to need to something like the following added to `python/default.nix`:
```
passthruFun = ... 
  envBuild =add-AddPackages (callPackage ./wrapper.nix { python = self; inherit (pythonPackages) requiredPythonModules; };
  withPackages = add-addPackages (import ./with-packages.nix { inherit buildEnv pythonPackages;};)
```
I've not got it working, and I need to get on to other things, so I wanted to ask if it is worth pursuing. You said you are against adding this to `withPackages`. Does this mean you have some issues just with the implementation i proposed, or is it more along the lines that you think an `addPackages` type extension is the wrong move in the first place? If its worth pursuing, could you give some guidance on what would be preferrable? Integrated into `buildEnv`s `wrapper.nix`? A separate `add-packages.nix` that would modify the `passthruFun.buildEnv` and `passthruFun.withPackages`?
