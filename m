From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] discourse: 3.1.0.beta2 -> 3.1.0.beta4, discourseAllPlugins: update all
Date: Fri, 28 Apr 2023 10:45:18 +0000
Message-ID: <228716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228716
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Closes #228426
Depends on #227286 (should get merged first, cc @shyim)

https://github.com/NixOS/nixpkgs/issues/228426#issuecomment-1524755784 has lots of details, most of which I will repeat here.

3.1.0.beta4: https://meta.discourse.org/t/3-1-0-beta4-new-notifications-menu-chat-and-sidebar-improvements-security-fixes-and-more/262044
3.1.0.beta3: https://meta.discourse.org/t/3-1-0-beta3-search-optimizations-resizable-chat-drawer-new-api-scopes-and-more/258274
diff: https://github.com/discourse/discourse/compare/v3.1.0.beta2..v3.1.0.beta4

---

Discourse bumped the minimum Ruby version from v3.1 to v3.2.

---

`sass-embedded` has been added as dependency, which in turn depends on `dart-sass-embedded` -- the reason why this PR depends on #227286.

I originally used `export SASS_EMBEDDED=${dart-sass-embedded.src}` instead of a full-blown patch (see #228426).
But this only really worked because `dart-sass-embedded` can't be built from source yet and because there is an additional nix-specific patch in the Rakefile:
https://github.com/ntkme/sass-embedded-host-ruby/blob/v1.62.0/ext/sass/Rakefile#L20-L30

I didn't expect that, and I kinda feel sorry for @ntkme who seems to receive quite a bunch of issues by nix-users.

v1.62.1 (which Discourse isn't using yet) has an even more complex nix/guix-specific handling :exploding_head:  https://github.com/ntkme/sass-embedded-host-ruby/commit/985f4e2cade4c5cbe4e7cfb2a9d3289c6993bd94 

I eventually settled on a different approach, the one currently present in this PR, which allows us to use `dart-sass-embedded` (`.out`) instead of `dart-sass-embedded.src` by patching the `Rakefile` to use a symlink instead of unpacking the release archive. 

---

And the final change (but I am lazy and simply copy-paste my comment):

```
# `app/assets/javascripts/discourse/package.json`'s postinstall
# hook tries to call `../node_modules/.bin/patch-package`, which
# hasn't been `patchShebangs`-ed yet. So instead we just use
# `patch-package` from `nativeBuildInputs`.
./asserts_patch-package_from_path.patch
```

---

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228716
base-commit: b2ef7956b631118c98f2e3de2f7594f6f844230c
