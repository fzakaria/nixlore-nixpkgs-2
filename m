From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mitmproxy: convert to python3Packages
Date: Thu, 23 Jul 2020 12:29:08 +0000
Message-ID: <93701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93701
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

For the [scripting API of mitmproxy](https://docs.mitmproxy.org/stable/addons-scripting/), it is useful to have it available as Python module:
- Converted mitmproxy to a Python 3 package
- I've also removed the following dependencies which are apparently not required (any more):
  * cffi
  * h11
  * hpack
  * itsdangerous
  * jinja2
  * markupsafe
  * publicsuffix2
  * pycparser
  * six
  * werkzeug
- Tests run fine on NixOS
- ~mitmproxy v5.2 is already out but apparently it has issues with urwid 2.1: https://github.com/mitmproxy/mitmproxy/pull/4086~
- Updated mitmproxy to v5.2

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93701
base-commit: 45d7f59da84623dae24841d858ae6c7f6c3c4545
