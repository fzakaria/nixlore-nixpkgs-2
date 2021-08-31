From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsMerge: automatic buildEnv's with chained packages
Date: Tue, 31 Aug 2021 04:11:41 +0000
Message-ID: <136263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136263
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
nix shell nixpkgs#hello nixpkgs#cowsay nixpkgs#dash -c dash -c 'hello|cowsay'
```
is awkward and repetitive. Especially if trying to use a flake not in the registry (eg: a github flake URI). This also doesn't look very nice in a shebang (https://github.com/NixOS/nix/pull/5189). The idea is to utilize syntax similar to https://github.com/DavHau/mach-nix and https://nixery.dev/. This change makes it easy to make a buildEnv by chaining together packages. 

```
nix shell nixpkgs#pkgsMerge.hello.cowsay.dash -c dash -c 'hello|cowsay'
``` 

###### Things done

Added an adapter alongside other `pkgs*` which recursively places all of top-level packages into the passthru of a buildEnv derivation. As one traverses through the passthru's, the paths are collected and incorporated into a buildEnv.

design decisions to think about:
- Name? pkgsMerge, pkgsEnv?
- Should order matter? When used with `nix run` we must pick either first or last item.
- Use first or last item's `mainProgram` value? Currently this uses the last item in the list. 
- Alias? "+" is convenient, but probably a bit too much overloading?
- `nix run nixpkgs#pkgsMerge.hello.cowsay.bash` doesn't work as expected due to PATH not being set for the program. This could be fixed in Nix pretty easily by setting the PATH to the `merged-environment/bin` itself around [here](https://github.com/NixOS/nix/blob/master/src/nix/run.cc#L176)
- does not work with non-top level derivations (eg: python, but we have mach-nix for that!)

This also works as an independent [flake](https://github.com/tomberek/-)! So it could just remain a quirky flake and not integrated into Nixpkgs.
```
nix shell github:tomberek/-#pkgsMerge.hello.cowsay.dash -c dash -c 'hello|cowsay'
```

### TODO
- [ ] get feedback
- [ ] finalize design
- [ ] docs
- [ ] `nix run` fixes

[![asciicast](https://asciinema.org/a/txZ2dZLbZS6ze3tGCtzseJTWv.svg)](https://asciinema.org/a/txZ2dZLbZS6ze3tGCtzseJTWv)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136263
base-commit: 6c10f151a1efc28f6fa7d474bda48378afcb6ff4
