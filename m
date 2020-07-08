From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockerTools.buildLayeredImage: fix created=now
Date: Wed, 08 Jul 2020 09:30:21 +0000
Message-ID: <92692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92692
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Building a layered docker image with `created = "now";` like so:
```nix
with import <nixpkgs> {};

pkgs.dockerTools.buildLayeredImage {
  name = "k8s-deployer";
  tag = "latest";
  created = "now";
  # ...
}
```
Fails with error:
```
these derivations will be built:
  /nix/store/w9bis8iriida0vj9ybfnlwd5yskzwj6k-k8s-deployer.tar.gz.drv
building '/nix/store/w9bis8iriida0vj9ybfnlwd5yskzwj6k-k8s-deployer.tar.gz.drv'...
Traceback (most recent call last):
  File "/nix/store/n59sj4r1rr1f6411wbsr1nx6zz33pq47-stream", line 309, in <module>
    main()
  File "/nix/store/n59sj4r1rr1f6411wbsr1nx6zz33pq47-stream", line 245, in main
    datetime.now(tz=datetime.timezone.utc)
AttributeError: type object 'datetime.datetime' has no attribute 'timezone'
builder for '/nix/store/w9bis8iriida0vj9ybfnlwd5yskzwj6k-k8s-deployer.tar.gz.drv' failed with exit code 1
```
`timezone` should be imported from `datetime`, not from `datetime.datetime`.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92692
base-commit: 141f9ce8073ac98205acaae18ea0f550fbba2b3d
