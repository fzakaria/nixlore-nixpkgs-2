From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] openjfx-modular-sdk, openjfx-sdk: add OpenJFX SDK
Date: Sat, 27 Feb 2021 12:36:06 +0000
Message-ID: <114559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114559
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`openjfx-sdk` consists with JAR files and .so libraries for JavaFX (OpenJFX) modules.  This can be used with `adoptopenjdk-bin`, `zulu`, and `graalvm11-ce` like this:
```
javac --module-path path/to/javafx-sdk/lib/ \
  --add-modules javafx.graphics,javafx.controls,javafx.media,javafx.web JavaSample.java

java --module-path path/to/javafx-sdk/lib/ \
  --add-modules javafx.graphics,javafx.controls,javafx.media,javafx.web JavaSample
```
Existing `openjfx`, which is used to build `openjdk`, is renamed to `openjfx-modular-sdk` for consistency.

This patch also enables `openjdk` to run JavaFX apps with `MediaPlayer`.

See also #106716.

###### How to test

To test this PR, try https://gist.github.com/taku0/2c52b0b13876fb892a69c92c81e8f019.

This opens JavaFX windows with `adoptopenjdk-bin` (11 and 15), `zulu`, `graalvm11-ce`, and `openjdk` (11 and 15).
Clicking `Hello, JavaFX!` should play a movie.
Closing windows labeled `Hello, Swing!` terminates the application.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114559
base-commit: e85e0f5492ddc078a5f10439840101a66fab0021
