From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calc: fails via "nix run nixpkgs#calc"
Date: Mon, 09 Oct 2023 19:23:01 +0000
Message-ID: <260051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260051
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It appears that calc doesn't run correctly via ```nix run nixpkgs#calc```
### Steps To Reproduce
Steps to reproduce the behavior:
1. ```nix run nixpkgs#calc```
### Expected behavior
I would expect this to run the calc application. ```nix-shell -p calc``` works as expected.

### Additional context
```console
> nix run nixpkgs#calc --debug                                                                                        ~
performing daemon worker op: 11
acquiring write lock on '/nix/var/nix/temproots/49994'
performing daemon worker op: 1
using cache entry '{"name":"flake-registry.json","type":"file","url":"https://channels.nixos.org/flake-registry.json"}' -> '{"etag":"W/\"5af996fe37b5c4ba47ef9b3d545ba977b527e2dcdc6e926dda7787b7db6bcf6e\"","url":"https://channels.nixos.org/flake-registry.json"}', '/nix/store/5fjljy6g6l4lfdxcb1hjkg4bwrs2kqpx-flake-registry.json'
performing daemon worker op: 11
performing daemon worker op: 12
looked up 'flake:nixpkgs' -> 'github:NixOS/nixpkgs/nixpkgs-unstable'
performing daemon worker op: 11
performing daemon worker op: 1
using cache entry '{"name":"source","type":"file","url":"https://api.github.com/repos/NixOS/nixpkgs/commits/nixpkgs-unstable"}' -> '{"etag":"W/\"d15a8c9660250b586804b5e251c82067558307d6a19080dbf48b8dd93328c60d\"","url":"https://api.github.com/repos/NixOS/nixpkgs/commits/nixpkgs-unstable"}', '/nix/store/xmq8pal0g0wbl4qg8zq9a2gaan8s82r0-source'
HEAD revision for 'https://api.github.com/repos/NixOS/nixpkgs/commits/nixpkgs-unstable' is 2646b294a146df2781b1ca49092450e8a32814e1
performing daemon worker op: 11
performing daemon worker op: 1
using cache entry '{"rev":"2646b294a146df2781b1ca49092450e8a32814e1","type":"git-tarball"}' -> '{"lastModified":1696757521,"rev":"2646b294a146df2781b1ca49092450e8a32814e1"}', '/nix/store/nnmkxf1vk9280k0jkxhgzysi0lxzxnhl-source'
performing daemon worker op: 26
got tree '/nix/store/nnmkxf1vk9280k0jkxhgzysi0lxzxnhl-source' from 'github:NixOS/nixpkgs/2646b294a146df2781b1ca49092450e8a32814e1'
checking access to '/nix/store/nnmkxf1vk9280k0jkxhgzysi0lxzxnhl-source/flake.nix'
evaluating file '/nix/store/nnmkxf1vk9280k0jkxhgzysi0lxzxnhl-source/flake.nix'
performing daemon worker op: 19
old lock file: {
  "nodes": {
    "root": {}
  },
  "root": "root",
  "version": 7
}
computing lock file node ''
new lock file: {
  "nodes": {
    "root": {}
  },
  "root": "root",
  "version": 7
}
trying flake output attribute 'apps.aarch64-darwin.calc'
using cached attrset attribute ''
trying flake output attribute 'packages.aarch64-darwin.calc'
using cached attrset attribute ''
trying flake output attribute 'legacyPackages.aarch64-darwin.calc'
trying flake output attribute 'calc'
using cached attrset attribute ''
using cached string attribute 'legacyPackages.aarch64-darwin.calc.type'
using cached string attribute 'legacyPackages.aarch64-darwin.calc.drvPath'
performing daemon worker op: 1
using cached string attribute 'legacyPackages.aarch64-darwin.calc.outPath'
using cached string attribute 'legacyPackages.aarch64-darwin.calc.outputName'
using cached string attribute 'legacyPackages.aarch64-darwin.calc.name'
using cached string attribute 'legacyPackages.aarch64-darwin.calc.pname'
performing daemon worker op: 40
querying info about missing paths...
starting pool of 24 threads
performing daemon worker op: 46
building of '/nix/store/s6ybb5cq4fv8v0fs49885ha19by3wk7l-calc-2.14.3.5.drv^out' from .drv file: created
building of '/nix/store/s6ybb5cq4fv8v0fs49885ha19by3wk7l-calc-2.14.3.5.drv^out' from .drv file: woken up
querying info about missing paths...
starting pool of 24 threads
entered goal loop
building of '/nix/store/s6ybb5cq4fv8v0fs49885ha19by3wk7l-calc-2.14.3.5.drv^out' from .drv file: init
building of '/nix/store/s6ybb5cq4fv8v0fs49885ha19by3wk7l-calc-2.14.3.5.drv^out' from .drv file: loading derivation
building of '/nix/store/s6ybb5cq4fv8v0fs49885ha19by3wk7l-calc-2.14.3.5.drv^out' from .drv file: have derivation
building of '/nix/store/s6ybb5cq4fv8v0fs49885ha19by3wk7l-calc-2.14.3.5.drv^out' from .drv file: done
building of '/nix/store/s6ybb5cq4fv8v0fs49885ha19by3wk7l-calc-2.14.3.5.drv^out' from .drv file: goal destroyed
dyld[49992]: Library not loaded: /lib/libcalc.2.14.3.5.dylib
  Referenced from: <no uuid> /nix/store/cv8vwkp8ghf6rmkvyqlxx6jvvazklcvc-calc-2.14.3.5/bin/calc
  Reason: tried: '/lib/libcalc.2.14.3.5.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/lib/libcalc.2.14.3.5.dylib' (no such file), '/lib/libcalc.2.14.3.5.dylib' (no such file), '/usr/local/lib/libcalc.2.14.3.5.dylib' (no such file), '/usr/lib/libcalc.2.14.3.5.dylib' (no such file, not in dyld cache)
[1]    49992 abort      nix run nixpkgs#calc --debug
```
### Notify maintainers

@matthewbauer

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260051
