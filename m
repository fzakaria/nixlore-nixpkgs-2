From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.roombapy: 1.6.2-1 -> 1.6.3
Date: Wed, 05 May 2021 08:14:49 +0000
Message-ID: <121776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121776
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update to latest upstream release 1.6.3

Change log: https://github.com/pschmitt/roombapy/releases/tag/1.6.3

Requires now `amqtt` (https://github.com/Yakifo/amqtt).

Along with the update for 1.6.3 were some changes in Home Assistant introduced (https://github.com/home-assistant/core/pull/49416). Tests are failing with 2021.4.x
```bash
building '/nix/store/qgmpvzn64pph608ph6afxpsvns0630kh-homeassistant-2021.4.6.drv'...
builder for '/nix/store/qgmpvzn64pph608ph6afxpsvns0630kh-homeassistant-2021.4.6.drv' failed with exit code 1; last 10 log lines:
      gc.collect()
  
  tests/components/shell_command/test_init.py::test_do_no_run_forever[pyloop]
    /nix/store/q6gfck5czr67090pwm53xrdyhpg6bx67-python3-3.8.9/lib/python3.8/asyncio/unix_events.py:917: RuntimeWarning: A loop is being detached from a child watcher with pending handlers
      warnings.warn(
  
  -- Docs: https://docs.pytest.org/en/stable/warnings.html
  =========================== short test summary info ============================
  ERROR tests/components/roomba/test_config_flow.py
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121776
base-commit: 2fa19503b93e87b9a0d04096454702516ea07fb6
