From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] adoptopenjdk-bin, graalvm11-ce, graalvm8-ce, zulu, zulu8: add support for GTK+ Look and Feel
Date: Mon, 28 Dec 2020 08:23:20 +0000
Message-ID: <107784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107784
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds Swing support and optional GTK+ theme for JDK packages.

See also #106716.

To test the packages, you can use https://github.com/taku0/swing-set-2:
```
for i in adoptopenjdk-hotspot-bin-11 adoptopenjdk-hotspot-bin-8 graalvm11-ce graalvm8-ce zulu zulu8
do
  nix-build -I nixpkgs=. -o "${i}" -A pkgs."${i}"
done

git clone --depth 1 https://github.com/taku0/swing-set-2
nix-build -I nixpkgs=. -o SwingSet2 ./swing-set-2

adoptopenjdk-hotspot-bin-8/bin/java -jar SwingSet2/SwingSet2.jar
# and other JDKs.
```
Then choose `Look & Feel` → `GTK Style Look & Feel` from the menu (Linux only).

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107784
base-commit: 009d4570d8515e9be9e447de620c9071273b8500
