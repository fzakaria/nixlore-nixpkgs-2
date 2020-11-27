From: "jtacoma" <jtacoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dart: support x86_64-darwin platform
Date: Fri, 27 Nov 2020 01:38:17 +0000
Message-ID: <105109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105109
X-GitHub-Login: jtacoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Nix works on MacOS, Dart works on MacOS, so let's make Dart available through Nix on MacOS too. Later, we can do the same for Flutter.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] ~NixOS~ (n/a: only adding support for Darwin.)
   - [x] macOS
     ```
     $ cat /etc/nix/nix.conf
     build-users-group = nixbld
     sandbox = true
     $ for v in 1.24.3 2.7.2 2.10.0 2.9.0-4.0.dev 2.11.0-161.0.dev ; do
       nix-build -E "with import <nixpkgs> {}; callPackage ./default.nix {version=\"$v\";}"
       r="$r $v:$?"
     done ; echo "$r"
     /nix/store/mw3v7784iz85gp2rw8j1gld6qsjnwcji-dart-1.24.3
     /nix/store/pnzn2vdpp7m0xxmwlwnghq57fh2fkn6b-dart-2.7.2
     /nix/store/83pvpas75ancdfxrghw6lzkkzai3gim9-dart-2.10.0
     /nix/store/s0k4p9b8pxw0fd0pp4h0ziz1xx44dmz1-dart-2.9.0-4.0.dev
     /nix/store/76znscxn89433yc9n80hwh7p472czaky-dart-2.11.0-161.0.dev
      1.24.3:0 2.7.2:0 2.10.0:0 2.9.0-4.0.dev:0 2.11.0-161.0.dev:0
     ```
   - [x] ~other Linux distributions~ (n/a: only adding support for Darwin.)
- [x] ~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~ (n/a: there are no relevant tests yet.)
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  ```
  [...]
  No diff detected, stopping review...
  [...]
  ```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  ```
  $ for v in 1.24.3 2.7.2 2.10.0 2.9.0-4.0.dev 2.11.0-161.0.dev ; do
      nix-build -E "with import <nixpkgs> {}; callPackage ./default.nix {version=\"$v\";}" && for f in result/bin/* ; do
        if [ -f $f ]; then
          $f --help 2>/dev/null 1>/dev/null || ( echo "\$ $f --help"; $f --help )
        fi
      done 
    done
  /nix/store/mw3v7784iz85gp2rw8j1gld6qsjnwcji-dart-1.24.3
  /nix/store/pnzn2vdpp7m0xxmwlwnghq57fh2fkn6b-dart-2.7.2
  /nix/store/83pvpas75ancdfxrghw6lzkkzai3gim9-dart-2.10.0
  $ result/bin/dartdevc --help
  Please specify the output file location. For example:
      -o PATH/TO/OUTPUT_FILE.js
  /nix/store/s0k4p9b8pxw0fd0pp4h0ziz1xx44dmz1-dart-2.9.0-4.0.dev
  $ result/bin/dartdevc --help
  Please specify the output file location. For example:
      -o PATH/TO/OUTPUT_FILE.js
  /nix/store/76znscxn89433yc9n80hwh7p472czaky-dart-2.11.0-161.0.dev
  $ result/bin/dartdevc --help
  Please specify the output file location. For example:
      -o PATH/TO/OUTPUT_FILE.js
  ```
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - (I'm not sure how to do that just yet!)
- [x] ~Ensured that relevant documentation is up to date~ (n/a: I searched and haven't found any relevant documentation.)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105109
base-commit: 4a43b8918f5695e5d61da46c96d62e9b4084da6c
