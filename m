From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tootle: 0.2.0 -> 1.0
Date: Thu, 04 Feb 2021 19:59:58 +0000
Message-ID: <111952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111952
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix  #111900

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review wip"                                                                                                                                      
this path will be fetched (0.04 MiB download, 0.15 MiB unpacked):
  /nix/store/3fl8iy9www8kx2yzdsqng0qbajza0z4q-nixpkgs-review-2.5.0
copying path '/nix/store/3fl8iy9www8kx2yzdsqng0qbajza0z4q-nixpkgs-review-2.5.0' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
   9889ae01be5..837b4d86baf  master     -> refs/nixpkgs-review/0
$ git worktree add /home/thiago/.cache/nixpkgs-review/rev-837b4d86baf835f561f8b6ae29e7436b3e214f08-dirty/nixpkgs 837b4d86baf835f561f8b6ae29e7436b3e214f08
Preparing worktree (detached HEAD 837b4d86baf)
HEAD is now at 837b4d86baf dhallPackages.Prelude: v20.0.0 -> v20.1.0
$ nix-env -f /home/thiago/.cache/nixpkgs-review/rev-837b4d86baf835f561f8b6ae29e7436b3e214f08-dirty/nixpkgs -qaP --xml --out-path --show-trace
Applying `nixpkgs` diff...
$ nix-env -f /home/thiago/.cache/nixpkgs-review/rev-837b4d86baf835f561f8b6ae29e7436b3e214f08-dirty/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
tootle (0.2.0 → 1.0)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/rev-837b4d86baf835f561f8b6ae29e7436b3e214f08-dirty/build.nix
1 package built:
tootle
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111952
base-commit: 837b4d86baf835f561f8b6ae29e7436b3e214f08
