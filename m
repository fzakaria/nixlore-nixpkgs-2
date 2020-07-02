From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hepmc3: 3.2.0 -> 3.2.2
Date: Thu, 02 Jul 2020 20:21:01 +0000
Message-ID: <92078.c653203865@nixpkgs.nixlore.dev>
In-Reply-To: <92078@nixpkgs.nixlore.dev>
References: <92078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92078#issuecomment-653203865
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I altered hepmc3 to override the python interpreter passed to root, so they should be coherent. But not a very elegant solution

> I still don't see how this is a problem of this specific expression. If you change it, you might as well change it everywhere in pkgs/development/python-modules.

because root is defined in `all-packages.nix` and hepmc3 is defined in `python-modules`. with exception of when they both get passed the same python version, it will be incoherent.

For example, the `python37Packages.hepmc3` on master fails due to compilation issues, but with the bump it will fail because it's trying to install for a different python interpreter

```
[13:21:19] jon@nixos ~/projects/nixpkgs (master)
$ nix-build -A python37Packages.hepmc3
...
-- Found Python3: /nix/store/f87w21b91cws0wbsvyfn5vnlyv491czi-python3-3.8.3/bin/python3.8 (found suitable version "3.8.3", minimum required is "3") found components:  Development Interpreter
-- HepMC3 python: Python verson 3.X found in /nix/store/f87w21b91cws0wbsvyfn5vnlyv491czi-python3-3.8.3/bin/python3.8. Python bindings generation is possible.
-- HepMC3 python: Tweek HEPMC3_Python_SITEARCH38 option to set the installation path for the python38 bindings.
-- HepMC3 python: HEPMC3_Python_SITEARCH38 defaults to /nix/store/f87w21b91cws0wbsvyfn5vnlyv491czi-python3-3.8.3/lib/python3.8/site-package
...
```
