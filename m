From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/amazon-init: add user-data shell script support
Date: Sat, 01 May 2021 09:02:45 +0000
Message-ID: <121376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121376
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are two use-cases we identified so far:

- the ability to initialize an EC2 instance from nixos configuration from other sources (say, you want to pull the nixos configuration from S3 and apply that)
- the ability to do some setup other than or before invoking `nixos-rebuild switch` (needed by #119760)

I personally am hitting both issues. This is particularly useful when using spot-fleet requests.

###### Things done

Added a test for this new feature (see `nixos/tests/amazon-init-shell.nix`).

Update: tested and verified by building the AMI and creating an EC2 instance with the following user_data:
```bash
#!/usr/bin/bash

echo successful > /tmp/evidence
```
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121376
base-commit: ada3e19b7a20424381a75e109ced34e59054e1d7
