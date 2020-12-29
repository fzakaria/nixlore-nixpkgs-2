From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] driftnet: 1.1.5 -> 1.3.0
Date: Tue, 29 Dec 2020 09:15:24 +0000
Message-ID: <107870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107870
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Would also be good if someone could unbreak the darwin build. Currently fails with log
```
layer2.c:22:14: fatal error: 'netinet/ether.h' file not found
    #include <netinet/ether.h>
             ^~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:356: layer2.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/private/tmp/nix-build-driftnet-1.3.0.drv-0/source/src/network'
make[1]: *** [Makefile:456: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-driftnet-1.3.0.drv-0/source/src'
make: *** [Makefile:430: all-recursive] Error 1
builder for '/nix/store/5b9s1wav6arj2vr9fzz1mjsfmh1zhw73-driftnet-1.3.0.drv' failed with exit code 2
error: build of '/nix/store/5b9s1wav6arj2vr9fzz1mjsfmh1zhw73-driftnet-1.3.0.drv' failed
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107870
base-commit: 13efba98613303971401b6872b92bfe8a8ed8612
