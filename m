From: "joedevivo" <joedevivo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fixes ssm-agent for 21.05
Date: Wed, 05 May 2021 01:22:38 +0000
Message-ID: <121758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121758
X-GitHub-Login: joedevivo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
ssm-agent wasn't starting on ec2 with a 21.05 AMI/

###### Things done
It turns out that ssm-agent expects a few files in `/etc/amazon/ssm`:
* amazon-ssm-agent.json.template
* seelog.xml.template

Unfortunately, the `/etc/amazon/ssm` is hardcoded; however, we've got `substituteInPlace` so I swapped in an ENV var `SSM_AGENT_ETC` and added that to the wrapper script.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of ~all~ binary files (usually in `./result/bin/`)
    - tested the wrapper, which launches the other bins
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Most importantly, I built an AMI with this package and removed the /etc/amazon/ssm entries in my `configuration.nix`.

The instance is reachable via ssm :tada:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121758
base-commit: 0cfa5cc54f43ccec1a6e62865c7f429b9a0f6374
