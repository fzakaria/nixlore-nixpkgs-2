From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] inkscape: 1.1.2 -> 1.2
Date: Sun, 15 May 2022 18:19:03 +0000
Message-ID: <173184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173184
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://inkscape.org/news/2022/05/16/inkscape-12/
https://media.inkscape.org/media/doc/release_notes/1.2/Inkscape_1.2.html
```
$ nix-review rev HEAD                               
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 65, done.
remote: Counting objects: 100% (63/63), done.
remote: Compressing objects: 100% (25/25), done.
remote: Total 65 (delta 34), reused 53 (delta 30), pack-reused 2
Unpacking objects: 100% (65/65), 176.16 KiB | 2.17 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   34e4df55664c..ea69f7982997  master     -> refs/nixpkgs-review/0
$ git worktree add /home/matt/.cache/nixpkgs-review/rev-2af19ca97cfa9eb904cf4db893163d55b95cf357/nixpkgs ea69f79829972187ecf6c1eaede4ce7a15d81736
Preparing worktree (detached HEAD ea69f7982997)
Updating files: 100% (30489/30489), done.
HEAD is now at ea69f7982997 Merge pull request #172988 from McSinyx/dendrite-0.8.5
$ nix-env --option system x86_64-linux -f /home/matt/.cache/nixpkgs-review/rev-2af19ca97cfa9eb904cf4db893163d55b95cf357/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 2af19ca97cfa9eb904cf4db893163d55b95cf357
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/matt/.cache/nixpkgs-review/rev-2af19ca97cfa9eb904cf4db893163d55b95cf357/nixpkgs -qaP --xml --out-path --show-trace --meta
38 packages updated:
adapta-gtk-theme arc-theme arx-libertatis asciidoc-full asciidoc-full-with-plugins ayu-theme-gtk-unstable capitaine-cursors cinnamon-screensaver clevis dblatex-full disorderfs emojione fim gnome-documents inkscape (1.1.2 → 1.2) inkscape-applytransforms inkscape-with-extensions (1.1.2 → 1.2) iso-flags-unstable iso-flags-unstable iso-flags-unstable k40-whisperer kabeljau luksmeta mate-utils mojave-gtk-theme-unstable numix-cursor-theme numix-solarized-gtk-theme plata-theme pop-gtk-theme python3.10-diagrams python310Packages.inkex (1.1.2 → 1.2) python3.9-diagrams python39Packages.inkex (1.1.2 → 1.2) rep spring springlobby tang wpa_gui

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/matt/.cache/nixpkgs-review/rev-2af19ca97cfa9eb904cf4db893163d55b95cf357/build.nix
error: builder for '/nix/store/pf7nk0iwaf61zmv57x1qxldrgbvarsgk-inkscape-applytransforms-0.pre+unstable=2021-05-11.drv' failed with exit code 2;
       last 10 log lines:
       > =============================== warnings summary ===============================
       > ../../nix/store/ry1qvmclhsi47c5h8g5agr32jwybjl06-python3.9-inkex-1.2/lib/python3.9/site-packages/inkex/elements/_svg.py:172
       >   /nix/store/ry1qvmclhsi47c5h8g5agr32jwybjl06-python3.9-inkex-1.2/lib/python3.9/site-packages/inkex/elements/_svg.py:172: DeprecationWarning: invalid escape sequence \s
       >     float(unit) for unit in re.split(",\s*|\s+", self.get("viewBox", "0"))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR tests/test_applytransform.py
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ========================= 1 warning, 1 error in 0.15s ==========================
       For full logs, run 'nix log /nix/store/pf7nk0iwaf61zmv57x1qxldrgbvarsgk-inkscape-applytransforms-0.pre+unstable=2021-05-11.drv'.
error: builder for '/nix/store/rvw9lmy156yjzrxvm0wbhvf92q5l71gx-spring-105.0.1-1486-g8581792.drv' failed with exit code 2;
       last 10 log lines:
       >       |                                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       >    40 |                                   __va_arg_pack ());
       >       |                                   ~~~~~~~~~~~~~~~~~
       > [ 50%] Linking CXX static library libassimp.a
       > [ 50%] Built target assimp
       > [ 50%] Linking CXX shared library ../../libunitsync.so
       > [ 50%] Built target unitsync
       > [ 50%] Linking CXX executable ../../../spring-dedicated
       > [ 50%] Built target engine-dedicated
       > make: *** [Makefile:146: all] Error 2
       For full logs, run 'nix log /nix/store/rvw9lmy156yjzrxvm0wbhvf92q5l71gx-spring-105.0.1-1486-g8581792.drv'.
error: 1 dependencies of derivation '/nix/store/wd6vdxq6ksi9nkpw4hr3a2m5xivqndba-springlobby-0.270.drv' failed to build
error: 3 dependencies of derivation '/nix/store/nbg5cp7nama5n27mgab1wkpwvmi2d97l-review-shell.drv' failed to build
1 package marked as broken and skipped:
gnome.gnome-documents

3 packages failed to build:
inkscape-extensions.applytransforms spring springLobby

34 packages built:
adapta-gtk-theme arc-theme arx-libertatis asciidoc-full asciidoc-full-with-plugins ayu-theme-gtk capitaine-cursors cinnamon.cinnamon-screensaver cinnamon.iso-flags-png-320x420 cinnamon.iso-flags-svg clevis dblatexFull disorderfs emojione fim inkscape inkscape-with-extensions iso-flags k40-whisperer kabeljau kakounePlugins.rep luksmeta mate.mate-utils mojave-gtk-theme numix-cursor-theme numix-solarized-gtk-theme plata-theme pop-gtk-theme python310Packages.diagrams python310Packages.inkex python39Packages.diagrams python39Packages.inkex tang wpa_supplicant_gui
```
These errors don't seem to have anything to do with inkscape; appear to be errors in the packages themselves. Unfortunately, inkex displays a different error after fixing the dependency.

I also test `result/bin/inkscape` and seemed to work correctly.

###### Description of changes

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/173184
base-commit: 09570ee4a943b5b3e686f71fa93e4745e33316d3
