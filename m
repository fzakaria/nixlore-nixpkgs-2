From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] osu-lazer: 2023.301.0 -> 2023.305.0
Date: Tue, 07 Mar 2023 09:02:17 +0000
Message-ID: <219954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219954
X-GitHub-Login: delan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This patch updates osu-lazer and osu-lazer-bin from 2023.301.0 to [2023.305.0](https://github.com/ppy/osu/releases/tag/2023.305.0), and includes @StepBroBD’s changes adding darwin support to osu-lazer-bin (delan/nixpkgs#2).

I’ve extended update.sh to also update the bin package. I couldn’t figure out how to do it with update-source-version though, since trying to update other platforms gives me an error:

```
$ update-source-version osu-lazer-bin "$new_version" --system=aarch64-darwin
error: a 'aarch64-darwin' with features {} is required to build '/nix/store/...', but I am a 'x86-64_linux' with features {benchmark, big-parallel, kvm, nixos-test}
```

I’ve tested both on NixOS 22.05 (still no time to upgrade sorry) with the following additional patch:

```diff
diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
index 3a56c35fe88..ff37f988ccf 100644
--- a/pkgs/games/osu-lazer/default.nix
+++ b/pkgs/games/osu-lazer/default.nix
@@ -29,6 +29,10 @@ buildDotnetModule rec {
   projectFile = "osu.Desktop/osu.Desktop.csproj";
   nugetDeps = ./deps.nix;
 
+  # TODO remove in NixOS 22.11
+  dotnet-sdk = dotnetCorePackages.sdk_6_0;
+  dotnet-runtime = dotnetCorePackages.runtime_6_0;
+
   nativeBuildInputs = [ copyDesktopItems ];
 
   runtimeDeps = [
```

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] ~~aarch64-linux~~
  - [ ] x86_64-darwin (untested!)
  - [ ] aarch64-darwin (untested!)
- [ ] ~~For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))~~
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219954
base-commit: ba18b89aa32d72db372efbd2459b63c27cacacb0
