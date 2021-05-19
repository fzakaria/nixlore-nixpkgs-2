From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jdk8: Remove default java.library.path
Date: Wed, 19 May 2021 17:36:19 +0000
Message-ID: <123708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123708
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This patch fixes https://github.com/NixOS/nixpkgs/issues/103493 for **JDK8 only**.

I'm upstreaming only for JDK8 to get quorum on the approach and then
adding the patches to the remaining versions.
```bash
❯ ./result/bin/java -XshowSettings:properties
Property settings:
    awt.toolkit = sun.awt.X11.XToolkit
    file.encoding = UTF-8
    file.encoding.pkg = sun.io
    file.separator = /
    java.awt.graphicsenv = sun.awt.X11GraphicsEnvironment
    java.awt.printerjob = sun.print.PSPrinterJob
    java.class.path = .
    java.class.version = 52.0
    java.endorsed.dirs = /nix/store/nhlpy8zcxncw52ylmk8aacii3h00cmf0-openjdk-8u272-b10/lib/openjdk/jre
    java.ext.dirs = /nix/store/nhlpy8zcxncw52ylmk8aacii3h00cmf0-openjdk-8u272-b10/lib/openjdk/jre
    java.home = /nix/store/nhlpy8zcxncw52ylmk8aacii3h00cmf0-openjdk-8u272-b10/lib/openjdk/jre
    java.io.tmpdir = /tmp
    java.library.path = (null)
```
See  `java.library.path = (null)`
Previously it was:
```
java.library.path = /usr/java/packages/lib
        /usr/lib/x86_64-linux-gnu/jni
        /lib/x86_64-linux-gnu
        /usr/lib/x86_64-linux-gnu
        /usr/lib/jni
        /lib
        /usr/lib
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123708
base-commit: 090f0937fbdd62334471f28445b976438f3a83a3
