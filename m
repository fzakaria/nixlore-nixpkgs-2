From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fixing import bug for built-in hooks
Date: Wed, 21 Feb 2024 22:15:06 +0000
Message-ID: <251418.c1958110899@nixpkgs.nixlore.dev>
In-Reply-To: <251418@nixpkgs.nixlore.dev>
References: <251418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251418#issuecomment-1958110899
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anund's approach almost solves the problem. The last hurdle for me was that the propagated build inputs needed to be injected to the environment:
```nix
pkgs.pre-commit.overrideAttrs(prevAttrs:
  with pkgs.python3Packages;
  let depsPath = makePythonPath prevAttrs.propagatedBuildInputs;
  in {
    makeWrapperArgs = (prevAttrs.makeWrapperArgs or []) ++ [
      "--prefix PYTHONPATH : ${depsPath}"
      "--prefix PYTHONPATH : $out/${python.sitePackages}"
    ];
  }
);
```
I'm not sure whether a difference between `python3Packages.python` and the python version used by the pre-commit derivation might occur and pose a problem, though.
