From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Use mpi attribute consistently to provide a default MPI implementation
Date: Sun, 10 Jan 2021 22:09:27 +0000
Message-ID: <108983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108983
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
All programs that need MPI libraries are using `openmpi` at the moment. However, some use `openmpi` directly while recent additions tended to use `mpi = openmpi` as input parameter. The change in this PR now makes consistent use of `mpi` as an input parameter for all derivations that use MPI. This allows for an easy, system-wide switch by simply overriding the `mpi`attribute via overlays, e.g.:
```
self: super:
{
  mpi = self.mpich;
}
```
This follows the idea of  https://github.com/NixOS/nixpkgs/pull/83888.

###### Things done
* Replaced all inputs openmpi -> mpi
* added `mpi = openmpi;` to `top-level/all-packages.nix`
* Where `mpi ? null` for optional building has been used, the option `useMpi ? false` has been added.
* Added a comment to the release notes, as the change from the previous point may break private overlays.
* Added a paragraph to the nixpkgs manual.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
 Run `mpi = openmpi` and partially for `mpi = mpich`.
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108983
base-commit: a6f6f739c865727a967ec1cbe2055bdff119d1e6
