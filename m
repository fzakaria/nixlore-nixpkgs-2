From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fetchipfs: support api/v0/get
Date: Sat, 04 Sep 2021 13:25:21 +0000
Message-ID: <136688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136688
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
the old fetchipfs only works, when the object is an "IPFS tarchive"

when the object is a directory, the [api method `tar/cat`](https://docs.ipfs.io/reference/http/api/#api-v0-tar-cat) fails:
```
curl -X POST "http://localhost:5001/api/v0/tar/cat?arg=bafybeiflkjt66aetfgcrgvv75izymd5kc47g6luepqmfq6zsf5w6ueth6y"
# {"Message":"not an IPFS tarchive","Code":0,"Type":"error"}

curl -s -w "%{http_code}" -o /dev/null -X POST "http://localhost:5001/api/v0/tar/cat?arg=bafybeiflkjt66aetfgcrgvv75izymd5kc47g6luepqmfq6zsf5w6ueth6y"
# 500
```
instead, we must use the [api method `get`](https://docs.ipfs.io/reference/http/api/#api-v0-get)
```
curl -o output.tar -X POST "http://localhost:5001/api/v0/get?archive=true&compress=false&arg=bafybeiflkjt66aetfgcrgvv75izymd5kc47g6luepqmfq6zsf5w6ueth6y"
```
this patch will also

* send POST requests to the ipfs api, since GET is no longer supported
* use manual retries, since curl would also retry on http 500 = wrong api method
* add a workaround for https://github.com/ipfs/go-ipfs/issues/8406

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### test
```nix
# fetchipfs-test.nix
# nix-build -E 'with import <nixpkgs> { }; callPackage ./fetchipfs-test.nix { }'
{ curl, stdenv }:
let
  fetchipfs = import ./fetchipfs { inherit curl stdenv; };
in
fetchipfs {
  # ipfs-desktop/assets/webui = 20 megabyte
  ipfs = "bafybeiflkjt66aetfgcrgvv75izymd5kc47g6luepqmfq6zsf5w6ueth6y";
  sha256 = "0p8w97j6rxnackm14p9npbra5a82irdb50i80qjc0pfpzjk781dm";
}
```
### todo

* test with other ipfs objects
* test the retry loop
* support fetching from public gateways = https://ipfs.io/api/v0/ etc
* allow to add a human-readable name as suffix to store path
* in the store path, always add the prefix `ipfs-` before the ipfs hash, so its easier to find ipfs objects in the store

---
GitHub: https://github.com/NixOS/nixpkgs/pull/136688
base-commit: a51aa6523bd8ee985bc70987909eff235900197a
