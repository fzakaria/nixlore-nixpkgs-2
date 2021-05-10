From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/containerd: minor cleanup
Date: Mon, 10 May 2021 11:06:28 +0000
Message-ID: <122440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122440
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Turns out that I initially misunderstood the containerd directory configurations. `root` is where containerd wants "persistent data" and `state` is where "runtime state" (ephemeral) lives. See: https://github.com/containerd/containerd/blob/master/docs/ops.md#base-configuration
I've changed directories to comply with systemd/nixos standards, i.e. `/var/lib/containerd` and `/run/containerd` respectively.

Also, systemd StartLimits must be in the `[unit]`-section, otherwise they are ignored. While moving them to `unitConfig`, I had to raise the limits to get reasonable startup times, now that start-limits are actually enforced. Feel free to raise opinions on restart-interval and start-limit _values_, because I chose the current ones rather arbitrarily, tbh.

NixOS tests run green locally with Kubernetes 1.20.5.

I'd like this to be part of release 21.05.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122440
base-commit: 92c5a672b322afd85342423871883a02936f42d7
