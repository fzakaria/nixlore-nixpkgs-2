From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Fri, 15 Jan 2021 20:47:39 +0000
Message-ID: <109477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes #108606.

This PR removes non-stable versions of Dart and Flutter. The reason is that Flutter/Dart is really old nowadays, specially the non-stable versions. Having to maintain multiple versions makes bumps more difficult. Removing it and focusing in the stable will make it easier to bump versions (at least I hope).

For those that need to use `beta` or `dev` versions of Dart/Flutter, there is still a way using the following example:
```nix
rec {
  dart-dev = dart.override({
    sources = { "2.12.0-242.0.dev-x86_64-linux" = {...}; }; # supply an attrset with the source so you want to download.
    version = "2.12.0-242.0.dev";
  });
  flutter-dev =  flutterPackages.mkFlutter {
    pname = "flutter-dev";
    version = "1.26.0-12.0.pre";
    src = fetchurl {...}; # supply your own source
    depsSha256 = "..."; # this is the SHA256 of Flutter dependencies, set it to `lib.fakeSha256`, build once and replace with the generated value
    patches = [ ]; # supply your own patches
    dart = dart-dev;
  } {};
}
```
**Bumps:**

dart: 2.10.0 -> 2.10.4, 2.10.4 -> 2.10.5
flutter: 1.22.0 -> 1.22.4, 1.22.4 -> 1.22.5

~~Didn't bump Flutter to version 1.22.5 because it is missing some dependency. I think it is lack of a proper Dart release with this version of Flutter (Google didn't release Dart 2.10.5), so it tries to download the dependency from https://pub.dev/ and fails because we use `--offline` flag during build.~~

~~I don't think this is something that will happen frequently, so I didn't bother trying to fix it, but we may need to create some way to solve dependencies online before building if this is a constantly issue in the future.~~

Flutter derivation is now build in a 2-pass process: the first step download its dependencies from https://pub.dev, creating a local repository cache, and the second step uses the repository cache from the first step to finally build Flutter. This makes the build process much more robust and future proof, since we don't depend on Google packaging Flutter with all dependencies anymore.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109477
base-commit: 0b5fd3b7847445f3683ff60c8b896a7f2adc3b0e
