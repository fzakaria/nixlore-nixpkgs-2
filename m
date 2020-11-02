From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Systemd with the `remote` feature enabled by default
Date: Mon, 02 Nov 2020 08:22:49 +0000
Message-ID: <102448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102448
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Since ae896e0, Systemd is no longer compiled with the journal gatewayd service because of an incompatibility between Systemd and libmicrohttpd. However, thanks to some updates, it is now building fine!

Note also the NixOS option `services.systemd.enableHttpGateway` is currently broken and this PR fixes it.

###### Things done

Set `withRemote` to `true` by default in `systemd` and disable this feature in `systemdMinimal`.

The test `systemd-journal` has been added to ensure the `systemd-journal-gatewayd` is running correctly.

This test is passing when https://github.com/NixOS/nixpkgs/pull/102156 is reverted (thanks @flokli for the build;)).

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102448
base-commit: b7ef4d7ddaf553b06329bfebd056f4765ff2de27
