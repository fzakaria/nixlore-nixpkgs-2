From: "ramirez7" <ramirez7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: callCabal2nix filters too much (Doesn't play nice with hpack yaml includes or local subpaths)
Date: Fri, 22 Sep 2023 21:35:38 +0000
Message-ID: <256769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256769
X-GitHub-Login: ramirez7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If you use `callCabal2nix` on a local `hpack` project that has includes, it will fail with an error like this:
```
       > *** found package.yaml. Using hpack...
       > *** hpack error: "/nix/store/8s2dikr76alrpzxk707ffyjixwvm6ikj-source/package.yaml: Yaml file not found: /nix/store/8s2dikr76alrpzxk707ffyjixwvm6ikj-source/hpack-common/defaults.yaml". Exiting.
```
[The issue is this source filtering.](https://github.com/NixOS/nixpkgs/blob/9495d7a46325d77dea9e750aa0d5f921ab3d5090/pkgs/development/haskell-modules/make-package-set.nix#L212-L214)

Also, if you try to pass `--subpath`, it will fail similarly - the subpath will be missing!

This only applies to local sources. If they are fetched, they're in the Nix store and `callCabal2nix` does not try to filter them.

### Steps To Reproduce

- Create initial haskell project with a `package.yaml`
- Create another yaml file in a subdirectory
- `include` that yaml file (say, `<<: !include hpack-common/defaults.yaml`)
- Try to pop a `nix-shell`. `callCabal2nix` will fail.

### Expected behavior

I expect there to be some way for me to tell `callCabal2nix` when additional sources are needed to generate the cabal file that `cabal2nix` will run on.

Adding `additionalFilters` to `extraCabal2nixOptions` would work. Then we could `||` those with this existing one.

**If nobody objects, I will send a PR this weekend/next week with a fix.**

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256769
