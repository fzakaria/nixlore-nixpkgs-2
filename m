From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/prometheus: init partial kubernetes SD config
Date: Thu, 27 May 2021 14:16:13 +0000
Message-ID: <124588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124588
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds basic support for Kubernetes self-discovery to Prometheus.

Only a few fields are supported:

- `api_server`
- `role`
- `tls_config`

Other fields, like those dealing with authentication, require some work, since prometheus [has moved](https://github.com/prometheus/prometheus/pull/8512) from the `bearer` field to `authorization.credentials`.

The `bearer`/`bearer_file` options, used throughout this module, are not supported anymore. Switching to the new options will be done in a follow-up PR.

Additionally, a block testing the configuration is added to the relevant NixOS test. This is there to validate the config only, i.e. no functional testing is performed on the Kubernetes SD funcionality at this time. I think testing the config is useful, since it would've caught that the `bearer` key mentioned above is no longer valid.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124588
base-commit: d8e73279b9e9dda14ba18d03f69c3747ae52a8b7
