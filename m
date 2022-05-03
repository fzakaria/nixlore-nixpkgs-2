From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: We have two separate Hy derivations
Date: Tue, 03 May 2022 18:25:38 +0000
Message-ID: <171428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171428
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
~/Projects/nixpkgs master
❯ rg "\bhy ="
pkgs/top-level/python-packages.nix
3952:  hy = callPackage ../development/python-modules/hy { };

pkgs/top-level/all-packages.nix
35035:  hy = callPackage ../development/interpreters/hy {};

pkgs/development/libraries/aspell/dictionaries.nix # Ignore this, another thing not related
479:  hy = buildOfficialDict {
```
The one in `python3Packages` is more up-to-date (1.0a3 vs 1.0a1, current version is 1.0a4 though), ~~however it seems also more incomplete (it is missing some dependencies, like `fastentrypoints` that reduces interpreter startup)~~. The second one is the oldest though.

Not sure what is the best solution here. It doesn't seem to make much sense to have Hy being considered a interpreter instead of a Python package (it even has `hyDefinedPythonPackages` attribute that AFAIK isn't any different from simply from using `buildPythonPackages` with `hy` and other dependencies as `buildInputs`). But I don't have sufficient context here.

We probably need to merge one in another and delete the other derivation.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `cd nixpkgs && nix repl`
2. `:lf ./`
3. ```
   nix-repl> legacyPackages.x86_64-linux.hy == legacyPackages.x86_64-linux.python3Packages.hy
   false # should be true
   ```
### Expected behavior
We should only have one Hy package.

### Screenshots
N/A

### Additional context
N/A

### Notify maintainers

@fabaff (`python3Packages.hy`)
@nixy (`hy`)
@Mazurel (`hy`)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.36, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/store/fj0r6l3gglr0k0b4dxn3hm8drcwclm36-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171428
