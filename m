From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vector: add sinks, sources and transforms as nixpkgs default features
Date: Mon, 26 Oct 2020 17:07:54 +0000
Message-ID: <101778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101778
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Thanks for including vector in nixpkgs.

I've only just started using vector, but I'd argue that the version built on Hydra should contain features "sources", "sinks" and "transforms" in order for it to be attractive to substitute from cache.nixos.org.

At first, this change raised the closure-size from 60MB -> 1217MB ! Apparently due to maxmindb.so including references to rustc. Since I have no easy way of debugging this nor testing geoip-transform for that matter, I decided to just patch out the geoip-transform from Cargo.toml for now. Not the best solution, but maybe safer than a blind `remove-references-to rustc` without knowing the consequences.

Let me hear what you think. :)

cc @thoughtpolice

PS. without the geo-ip transform, the change in path size is:
```
# before
/nix/store/hr3lpixb226r1656dgavqilj2a4hh1m2-vector-0.10.0          62944896

# after
/nix/store/2fcf8pvm5nddvplk4i96njjlxswh252a-vector-0.10.0         109147488
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101778
base-commit: a7a1447e5d40a9ad90983d33e151f5474eddeed9
