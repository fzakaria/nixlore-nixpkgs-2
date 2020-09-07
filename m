From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/netdata: add config option for disabling analytics
Date: Mon, 07 Sep 2020 14:01:40 +0000
Message-ID: <97361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97361
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `services.netdata.enableAnalyticsReporting` (default true), an option that sets a `DO_NOT_TRACK` environment variable to inform Netdata that it should not send usage statistics.

###### Motivation for this change
Netdata [sends usage statistics](https://learn.netdata.cloud/docs/agent/anonymous-statistics) to Google Analytics by default. There is an opt out mechanism that requires either placing a file called `.opt-out-from-anonymous-statistics` in Netdata's config directory, or setting the `DO_NOT_TRACK` environment variable; the latter seemed like the easier solution. 

There is no way to opt out via the config file, so this necessitates a new option. The option defaults to true for consistency with upstream. 

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I checked if the systemd unit is configured with the environment variable properly, but did not try to verify whether or not Netdata actually sends or doesn't send analytics according to it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97361
base-commit: 56a18909eea8dafd37543e3d9316e76325173ab6
