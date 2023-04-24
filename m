From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix cannot build aarch64-darwin Haskell binaries that don't require a nix store
Date: Mon, 24 Apr 2023 14:54:19 +0000
Message-ID: <227966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227966
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When you download the ghc compiler with something like ghcup and compile a binary from aarch64-darwin, it produces a binary that links to normal apple system libraries.

Replicating this common use case doesn't seem possible on Nix due to the lack of truly static libraries on darwin.

### Steps To Reproduce
Steps to reproduce the behavior:

```
$ nix build nixpkgs#pkgsStatic.shellcheck --print-out-paths
$ otool -L /path/to/that/shellcheck
... dynamic links into nix store aarch64-darwin users without nix won't have ...
```

### Expected behavior

For `pkgsStatic.shellcheck` or Haskell programs using `pkgsStatic.haskell.packages.ghcx` to run on aarch64-darwin because they produce binaries that don't link into the nix store.

### Notify maintainers

@cdepillabout @angerman @sternenseemann 

### Metadata
Apple m1 that is aarch64-darwin

TODO get actual nix-info output:

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227966
