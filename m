From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stork: 1.1.0 -> 1.2.0
Date: Thu, 22 Apr 2021 03:28:28 +0000
Message-ID: <120133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120133
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Stork has a new release, [v1.2.0](https://github.com/jameslittle230/stork/releases/tag/v1.2.0).

Run results
```
$ ../nixpkgs/result/bin/stork build --input stork/config.toml --output stork/index.st
Index built, 189,779 bytes written to stork/index.st.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/120133
base-commit: 391c5fcb5af55c05d7b65b67758175ad7b9900e5
