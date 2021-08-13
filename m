From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emscripten: 2.0.10 -> 2.0.26
Date: Fri, 13 Aug 2021 14:51:20 +0000
Message-ID: <133217.c898511741@nixpkgs.nixlore.dev>
In-Reply-To: <133217@nixpkgs.nixlore.dev>
References: <133217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133217#issuecomment-898511741
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know who might be able to tell us how to implement it properly?

Not sure, sorry :o
I usually try to find similar examples in Nixpkgs but they can be difficult to find due to the size and there aren't always any.

> I could expose it as llvmPackages_*.passthru.release_version or as llvmPackages_*.clang.passthru.release_version.

I would've probably exposed it as `llvmPackages_*.llvm.passthru.release_version` because that seems like the main attribute but I don't have a strong opinion/preference on this. `llvmPackages_*.passthru.release_version` might be nice as well but I'm not sure how to implement that (would require having a look at how `stdenv.mkDerivation` handles `passthru` but I assume that part is only relevant for derivations as well - since your current implementation already exposes `release_version` as `llvmPackages_*.release_version` and it's just a string instead of an derivation it might already be fine).

Anyway, I hope my comment didn't seem like a request to change that part, it was just meant as a FYI that this might potentially cause problems that would need to be addressed later.

Actually, I just took a brief look at `pkgs/top-level/python-packages.nix` and it also contains a lot of special attributes, e.g.:
```
  inherit (python.passthru) isPy27 isPy35 isPy36 isPy37 isPy38 isPy39 isPy3k isPyPy pythonAtLeast pythonOlder;
  inherit python bootstrapped-pip buildPythonPackage buildPythonApplication;
  inherit fetchPypi;
  inherit hasPythonModule requiredPythonModules makePythonPath disabled disabledIf;
  inherit toPythonModule toPythonApplication;
  inherit buildSetupcfg;
```
So the current approach might be fine (bundling the exposed attributes in an attribute set like `passthru.release_version` might be nice to make them more discoverable and avoid potential name collisions but the name `passthru` might be confusing in this case and I'm not sure what else to use as e.g. `meta` also already has another meaning).

And sorry for the delay, I was a bit busy and lost track of this.
