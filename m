From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Repeatable fetcher tests
Date: Fri, 13 Aug 2021 09:59:22 +0000
Message-ID: <133739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133739
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Fetchers are hard to test because when the output sha is verified, Nix won't download it again.
This leads to confusion and PRs that are effectively untested because the others do not realize that they need to remove the store path before testing.

Examples:

#133515

### Steps To Reproduce
Steps to reproduce the behavior:
1. change a fetcher
2. nix-build
3. break the fetcher
3. nix-build
4. "success" but the fetcher is broken
5. make a PR
6. wasted effort

### Expected behavior

The fetcher runs every time. This is expected but not realistic, because Nix can not guess what to re-fetch.
Instead, we can make fetcher testing easier by adding fetcher tests following the pattern:
```nix
let
  plain = fetchFoo { ... };

  computeSaltedHash = salt: runCommand "source" {} ''
    cp -r --no-preserve-mode ${plain} src
    echo ${salt} >src/fetcher-test-salt

    # not sure which command this should be
    compute-nar-hash src >$out
  '';

  fetchWithSaltedHash = salt: plain.override {
    postFetch = "echo ${salt} >$out/fetcher-test-salt";
    sha256 = builtins.readFile computeSaltedHash; # "import from derivation"
  }

in
f {
  tests.fetch-salted = fetchWithSaltedHash;
}
```
So this uses IFD which is probably ok for ofborg?
Regarding `f`; instead of `passthru` somewhere, we'll have to use `__functor` to set `tests.fetch-salted` on the fetchers because they're functions.
The salt may need to be passed externally in case of pure evaluation. We could make it a Nixpkgs `config` parameter that defaults to `builtins.currentTime`.

### Screenshots

### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - fetchgit
 - fetchFromGitHub
 - fetchsvn
 - dockerTools.pullImage
 - fetch*
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133739
