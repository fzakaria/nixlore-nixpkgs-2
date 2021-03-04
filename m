From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stork: init at 1.1.0
Date: Thu, 04 Mar 2021 03:12:34 +0000
Message-ID: <115043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115043
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds fine and all three commands work when tested on my own static site.

Run results
```
$ ../nixpkgs/result/bin/stork --build stork/config.toml
Index built, 137,496 bytes written to stork/index.st.
13,749 bytes/entry (average entry size is 2,156 bytes)
	0.023s to build index
	0.004s to write file
	0.027s total

$ ../nixpkgs/result/bin/stork --test stork/config.toml
Serving from http://127.0.0.1:1612
Press ctrl-C to exit.
^C%

$ ../nixpkgs/result/bin/stork --search stork/index.st "equality"
{
  "results": [
    {
      "entry": {
        "url": "[...]",
        "title": "Equational theories",
        "fields": {}
      },
      "excerpts": [
        {
          "text": "Syntactic equality [1.4] \\(\\alpha\\) -conversion [1.5] \\(\\beta\\) -conversion Capture-avoiding",
          "highlight_ranges": [
[...]
```
###### Motivation for this change

A useful Rust package to create an index for searches on static sites.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115043
base-commit: 78aa2c4e9369df3c20f5e373d28b4915e327a103
