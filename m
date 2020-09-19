From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixosTests.magnetico: wait for open port and make curl actually fail
Date: Sat, 19 Sep 2020 00:38:30 +0000
Message-ID: <98244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98244
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF #97479

The port is simply not opened yet because the database schema update wasn't completed yet.

Additionally the curl calls would never give a reasonable exit code without `--fail`.
```
machine # [   38.282835] magneticod[819]: 2020-09-18T18:36:17.306Z      INFO    magneticod v0.11.0 has been started.
machine # [   38.323145] magneticod[819]: 2020-09-18T18:36:17.312Z      INFO    Copyright (C) 2017-2020  Mert Bora ALPER <bora@boramalper.org>.
machine # [   38.367219] magneticod[819]: 2020-09-18T18:36:17.312Z      INFO    Dedicated to Cemile Binay, in whose hands I thrived.
machine # [   38.406781] magneticod[819]: 2020-09-18T18:36:17.313Z      INFO    Compiled on 2020-09-11T20:32:29Z
machine: must succeed: /nix/store/5kr4s9crcx6hg9yhbdgzsf9zkmi5ijpg-curl-7.72.0-bin/bin/curl -u user:password http://localhost:8081
machine # [   38.488333] magneticod[819]: 2020-09-18T18:36:17.515Z      WARN    Updating database schema from 0 to 1... (this might take a while)
machine # [   38.527766] magneticod[819]: 2020-09-18T18:36:17.524Z      WARN    Updating database schema from 1 to 2... (this might take a while)
machine # [   38.591597] magneticod[819]: 2020-09-18T18:36:17.547Z      WARN    Updating database schema from 2 to 3... (this might take a while)
machine # curl: (7) Failed to connect to localhost port 8081: Connection refused
```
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98244
base-commit: f6e70564fc18d3e941b5b144143f9029099cb00a
