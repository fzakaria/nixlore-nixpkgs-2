From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] home-assistant: add allowlist_external_dirs to systemd unit ReadWritePaths
Date: Thu, 19 Nov 2020 12:40:57 +0000
Message-ID: <104268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104268
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Home Assistant has configuration setting `allowlist_external_dirs` to grant access to a directory (save security camera footage, etc.), but the service unit file has  `ProtectSystem` enabled, blocking access to this. If the configuration is managed through NixOS, the paths are automatically added, and since the option is declared as a list now you can add paths manually in other cases through `systemd.services.home-assistant.serviceConfig.ReadWritePaths = [ ... ];`

###### Things done
modified nixos/modules/services/misc/home-assistant.nix to add specified paths in
`services.home-assistant.config.homeassistant.allowlist_external_dirs` to the systemd service's ReadWritePaths.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104268
base-commit: 15fb3be1c0e2ffde6cbf298203210cf56e79e95c
