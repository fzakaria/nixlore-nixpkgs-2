From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/jellyfin: add some systemd security options
Date: Thu, 17 Sep 2020 19:38:15 +0000
Message-ID: <98176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98176
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was reading through the changes introduced in transmission by https://github.com/NixOS/nixpkgs/pull/92106, and I kinda drank the Kool-Aid and thought that the Jellyfin module (among others) needed some systemd security options.

I have been using jellyfin with most of these options for a few days now, without noticing too much.

All in all, this brings the score of `systemd-analyze security jellyfin` from 9.2, all the way down to 1.6 :tada:

To harden even more, we could:

- use `ProtectHome = true`
- use `ProtectSystem = "strict"`
- use the `RootDirectory` and ask the end user to provide us with paths to whitelist, and use them in `BindReadOnlyPaths` / `BindPaths`

These three propositions are not in this PR, as they most likely could break existing setups, but I have been using them in my personal server, and they seem to work well:

  Possible additional hardening
```nix
{
  ProtectHome = true;
  ProtectSystem = "strict";

  BindReadOnlyPaths = [
    "/nix/store"

    "/etc/ssl/certs"
    "/etc/static/ssl/certs"

    "/paths/to/allow/read-only"
  ];

  BindPaths = [ "/paths/to/allow/read-write" ];

  RuntimeDirectory = "jellyfin";
  RootDirectory = "/run/jellyfin";
}
```
**Note**: if you want to test this and you are on NixOS 20.03, note that the `PrivateUsers = true;` doesn't seem to work with systemd 243.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @nyanloutre @purcell what do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98176
base-commit: 6dbdd13e8ac74e41914fb99928930eeb4e12f907
