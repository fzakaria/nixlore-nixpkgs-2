From: "jasontbradshaw" <jasontbradshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kodi: Fix Blu-ray ISO playback
Date: Tue, 11 May 2021 15:34:13 +0000
Message-ID: <122597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122597
X-GitHub-Login: jasontbradshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally, attempting to play a Blu-ray ISO resulted in errors like:
```
2021-05-10 22:04:30.045 T:875821 WARNING <general>: CreateLoader - unsupported protocol(udf) in udf://%2fkodi-test-library%2fblu-ray-test.iso/BDMV/index.bdmv
```
and a failure to play the ISO file.

This log message originates from
https://github.com/xbmc/xbmc/blob/a80d1293b0579bbed7dd7d20304ba34a20519f78/xbmc/filesystem/FileFactory.cpp#L177,
which can only be generated when the check at
https://github.com/xbmc/xbmc/blob/a80d1293b0579bbed7dd7d20304ba34a20519f78/xbmc/filesystem/FileFactory.cpp#L139-L142
doesn't exist and hence doesn't recognize the `udf://` protocol at all.

This ensures that the UDF-reading library is built and included
correctly, which allows Blu-ray ISO files to be played back successfully
once again.

I tested this on my local NixOS installation by making the change, then
running:
```
nix-shell -p kodi -I "nixpkgs=${NIXPKGS}" --command kodi
```
locally with success and seeing playback succeed for Blu-ray ISO files
using Kodi launched from within the shell.

###### Motivation for this change
Fix Blu-ray ISO playback in Kodi 19.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122597
base-commit: 5ac5828a6f6380f52007a3a7f2e2258e7c1fd3f7
