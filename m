From: "lb5tr" <lb5tr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vcv-rack: fix broken pffft reference
Date: Tue, 15 Sep 2020 16:22:12 +0000
Message-ID: <98051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98051
X-GitHub-Login: lb5tr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
VCV-Rack fails to install due to broken https://bitbucket.org/jpommier/pffft revision (revision does't exist anymore, results in 404 when trying to download from bitbucket):
```
$ nix-env -i VCV-Rack

...

trying https://bitbucket.org/jpommier/pffft/get/29e4f76ac53bef048938754f32231d7836401f79.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
builder for '/nix/store/zvvly7vp99xs40a7qplvl6ch0v27ggg6-source.drv' failed with exit code 1
cannot build derivation '/nix/store/i5c7ciilfyrjf4s3zxmgjmgy3zikvafq-VCV-Rack-1.1.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/i5c7ciilfyrjf4s3zxmgjmgy3zikvafq-VCV-Rack-1.1.6.drv' failed
```
###### Things done

Updated the revision to current `master` head. Checksum of the tarball didn't change so this change should be safe to merge.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98051
base-commit: 9232ca2ac1d120526c30f1f90a69fe8db23437c8
