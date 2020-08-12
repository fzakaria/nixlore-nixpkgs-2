From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/nginx: move configuration testing script into reload command
Date: Wed, 12 Aug 2020 16:17:12 +0000
Message-ID: <95264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95264
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    nixos/nginx: move configuration testing script into reload command

    nginx -t not only verifies configuration, but also creates (and chowns)
    files. When the `nginx-config-reload` service is used, this can cause
    directories to be chowned to `root`, causing nginx to fail.

    This moves the nginx -t command into a second ExecReload command, which
    runs as nginx's user. While fixing above issue, this will also cause the
    configuration to be verified when running `systemctl reload nginx`, not
    only when restarting the dummy `nginx-config-reload` unit. The latter is
    mostly a workaround for missing features in our activation script
    anyways.

Follow-up of https://github.com/NixOS/nixpkgs/pull/95249

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95264
base-commit: e11d5112226f2f2da5dca8f10a80599095ba222d
