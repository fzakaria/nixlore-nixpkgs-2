From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nvidia: Preliminary nVidia/AMD PRIME and dynamic power management support
Date: Wed, 14 Oct 2020 20:32:45 +0000
Message-ID: <100519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100519
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This permits nVidia PRIME to be used in AMD/nVidia configurations, such as on the Zephyrus G14. It also adds a flag for dynamic power management, which should (when fully baked) allow the nVidia dGPU to be fully powered off while unused.

Caveats:

-  Most (non-Intel?) machine configurations are not supported by the Dynamic Power Management code yet. This includes the G14. Enabling it in fact increases power draw slightly. (The same configuration is hilariously buggy on Windows. nVidia appears to have made the safe choice in not permitting it on Linux.)

- Including "nvidia" in xserver.videoDrivers is required, and should probably be done by default. This PR is only concerned with supporting the G14's hardware, but I think that would be a good idea. However:

- videoDrivers isn't deduplicated, and each entry creates a separate Device section in xorg.conf. This means including "amdgpu" or "modesetting" in videoDrivers breaks PRIME in an unobvious fashion, permitting X11/Wayland to *appear* to work, but causing any invocation of the dGPU to throw GLX errors.

- Some people may genuinely have multiple GPUs of the same brand, so unconditionally deduplicating them is no good either.

This is all equally true for Intel-based PRIME, and has no bearing on the PR. Just food for thought.

Tested on a Zephyrus G14.
- With nVidia disabled: 6.5W power draw.
- With nVidia enabled (via PRIME offloading): 12W power draw.

This roughly matches Windows. (Insert rant on malfunctioning dynamic power management here. I'm sure it'll all be in order in a couple of months.)

Not tested, because my hardware doesn't support it:
- Sync mode.
- Dynamic power management, beyond "Does it obviously break anything". It's marked 'experimental' for a reason...

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/100519
base-commit: 84420802f428daf5d322b7a45e3efc766a703a89
