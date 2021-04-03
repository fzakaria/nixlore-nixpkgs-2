From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualisation/containers: move to settings model for containersConf
Date: Sat, 03 Apr 2021 14:17:04 +0000
Message-ID: <118409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118409
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- virtualisation/containers: move extraConfig to settings model
- virtualisation/podman: move nvidia settings to new containersConf settings model

###### Motivation for this change

Using the nvidia Docker runtime with podman requires some additional settings
in `containers.conf`. After the additiion of `catatonit` using the nvidia docker
runtime with podman stopped working due to the way TOML works: repeated top level keys are not allowed.

Since we need to override the settings in the podman module, and since
we need to override the `[engine]` key, we *could* simply tack on the
settings necessary, since the last key specified in the creation of `containers.conf`
happens to be engine.

This is really bad idea, because it's very fragile: if any changes to the `virtualisation/containers.nix`
module move the `containers.conf` settings around in basically any way, using
the nvidia docker runtime with podman will again break.

This PR moves to the new `settings` model, allowing dependents of `containers.conf`
to add or change settings without having to worry about fragile configuration.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Closes #118680

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118409
base-commit: cf42b2eb0f8e2b7b22b1257c0a2d7a2f6ea1f87c
