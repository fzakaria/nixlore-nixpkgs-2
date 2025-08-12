From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add an "addPackages" utility to python buildEnv
Date: Tue, 12 Aug 2025 10:41:25 +0000
Message-ID: <97467.c3178780250@nixpkgs.nixlore.dev>
In-Reply-To: <97467@nixpkgs.nixlore.dev>
References: <97467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97467#issuecomment-3178780250
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit of a follow-up question here. Does anyone know a robust way to check if a Python derivation is already "wrapped", i.e. the result of a `python.withPackages` call already? I need something like that to implement a function like the following:

```nix
  # Add packages to a Python environment. Works if you pass something like either
  # a) python3
  # b) python3.withPackages (ps: [...])
  # See https://github.com/NixOS/nixpkgs/pull/97467#issuecomment-689315186
  addPackagesToPython =
    python: packages:
    # TODO: checking python ? "env" by itself stopped working because "env" ended up 
    # being a key of the base derivation "python3" as well. Is there a robust way 
    # to determine if this Python is already wrapped?
    if python ? "env" && lib.isDerivation python.env then
      python.override (old: {
        extraLibs = old.extraLibs ++ packages;
      })
    else
      python.withPackages (ps: packages);
```
