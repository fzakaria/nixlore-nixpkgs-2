From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Tue, 26 Jan 2021 19:11:12 +0000
Message-ID: <110873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/issues/108649

Using the official test suite is nice. Currently some random tests are enabled, the hardest part of this whole story seems to be: which tests should be enabled?

Note that running the 'sanity' tests already takes over 40 minutes, which is unacceptable. @adisbladis and me had a quick chat over on IRC (https://logs.nix.samueldr.com/nixos/2021-01-10, search for Mindavi and adisbladis), and we determined that ~10 mins is a good amount of time to shoot for (this is quite arbitrary, and based on the fact that ZFS is a fundamental part of the system).

There are some things I'd like feedback on:

- Do we want to combine the zfs.nix and this one (zfs-tests.nix currently)?
- Is there a way to conditionally not remove the test suite files? I've commented out the line and tried some things with a variable as function argument, but couldn't figure out how to combine `override` and `overrideAttrs` (they're both needed).
- Is it acceptable that ZFS is rebuilt? This is currently done because the build scripts are changed (due to changes required to the test scripts).

All the currently enabled tests are passing, but (as can be seen in the test script) some of the tests fail. I'm not sure why, and the failing tests may be contributing to the long sanity test time as well.

This one in particular seems to be a culprit:
```
file_wait_event exceeded 120.289 seconds
ERROR: file_wait_event /var/tmp/zed/zed.debug.log sysevent.fs.zfs.scrub_start exited 1
```
It can be seen multiple times in a failure log.

I think the first step for this should be that we decide on where to put this and how to handle the ZFS conditional building / inclusion of the test suite. After this is merged, it's possible to look into what tests are best to run. This set will at least do _something_ in the good direction. If you have suggestions, please let me know. I don't want to be bikeshedding about which ones to run exactly now though. I'll trust any good advice on this, as long as the runtime stays acceptable.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@adisbladis
@Atemu

Attached is a test log of some of the failing tests, with the data of the logfiles that the ZTS generates included.

[zfs-tests-failing-tests-dump.txt](https://github.com/NixOS/nixpkgs/files/5875502/zfs-tests-failing-tests-dump.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110873
base-commit: e4a33b656fb87a5f0694bb2a3f660ec1af75ce41
