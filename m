From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] home-assistant: 2021.3.4 -> 2021.4.0
Date: Wed, 07 Apr 2021 19:29:50 +0000
Message-ID: <118758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118758
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Waiting for #118176 @fabaff

https://www.home-assistant.io/blog/2021/04/07/release-20214/

nixosTests.home-assistant probably still broken because of #110863. No idea what is wrong there.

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
```
       Outdated dependencies        
┏━━━━━━━━━━━━━━━┳━━━━━━━━━┳━━━━━━━━┓
┃ Package       ┃ Current ┃ Wanted ┃
┡━━━━━━━━━━━━━━━╇━━━━━━━━━╇━━━━━━━━┩
│ numpy         │ 1.20.1  │ 1.20.2 │
│ pillow        │ 8.1.1   │ 8.1.2  │
│ plexapi       │ 4.5.0   │ 4.5.1  │
│ plexwebsocket │ 0.0.12  │ 0.0.13 │
└───────────────┴─────────┴────────┘
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118758
base-commit: 5db7e33f1d642852764ce0f756b98cff09cad23f
