From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stork: 1.2.0 -> 1.2.1
Date: Thu, 13 May 2021 07:20:17 +0000
Message-ID: <122799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122799
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to latest release, [v1.2.1](https://github.com/jameslittle230/stork/releases/tag/v1.2.1), consisting of bug fixes.

Run results
```
$ ../nixpkgs/result/bin/stork build --input stork/config.toml --output stork/index.st
Index built, 481,014 bytes written to stork/index.st.

$ ../nixpkgs/result/bin/stork search --index stork/index.st --query beta
{
  "results": [
    {
      "entry": {
        "url": "https://chuahou.dev/miso/uni/lc/notes/reductions.html",
        "title": "LC, Reductions",
        "fields": {}
      },
      "excerpts": [
        {
[...]

$ ../nixpkgs/result/bin/stork test --input stork/config.toml
Open <http://127.0.0.1:1612> in your web browser to visit the test page.
Press ctrl-C to stop the server.
^C%
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after): 48922448 (46.7M) → 46636768 (44.5M)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122799
base-commit: e948a04cde32f9c2551a773da5742248f6d95b8c
