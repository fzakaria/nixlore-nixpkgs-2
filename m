From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/zrepl: init
Date: Sun, 14 Feb 2021 07:15:13 +0000
Message-ID: <113090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113090
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

People have expressed interest in a zrepl module for NixOS, so I've done the bare minimum to get one up and running. The module conforms to RFC 42 which made it much easier to get the module up and running, considering there was no real "logic" to implement.

Note that I have tested none of the functionality of the service yet, and thus am opening this as a draft.

I tried to have the config be validated at build time, but that doesn't work  if you use a config that requires access to certs (the `configcheck` subcommand actually tries to read the file).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc potentially interested parties: @grahamc @ElvishJerricco @Infinisil

Example config translated from the [snap example](https://github.com/zrepl/zrepl/blob/96d5288667f23bdda34327129e75967ab3ac0f28/config/samples/snap.yml):
```
{
    services.zrepl = {
        enable = true;
        settings = {
            jobs = [
                {
                    name = "snapjob";
                    type = "snap";
                    filesystems = {
                        "tank/frequently_changed<" = true;
                    };

                    snapshotting = {
                        type = "periodic";
                        interval = "2m";
                        prefix = "zrepl_snapjob_";
                    };

                    pruning = {
                        keep = [
                            { type = "last_n"; count = 60; }
                        ];
                    };
                }
            ];
        };
    };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113090
base-commit: 83dba0edb81391a32df07d2005a01c29f779edc4
