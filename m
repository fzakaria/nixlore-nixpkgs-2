From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] protonvpn-cli: 2.2.6 -> 3.11.1, protonvpn-cli_2: init at 2.2.11
Date: Thu, 28 Apr 2022 04:12:41 +0000
Message-ID: <170726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170726
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This is a major update on ProtonVPN CLI. I was able to test it with my basic account and here are the logs:
```
2022-04-28 03:59:41,850 — cli.py — INFO — __init__:17 — 
-------------------------------------------------

-----------	Initialized protonvpn-cli	-----------

-------------------------------------------------
2022-04-28 03:59:41,850 — cli.py — INFO — __init__:29 — ProtonVPN CLI v3.11.1 (protonvpn-nm-lib v3.8.0; proton-client v0.7.1)
2022-04-28 03:59:41,857 — cli.py — INFO — __init__:64 — CLI command: Namespace(command='c', version=False, help=False, get_logs=False)
2022-04-28 03:59:41,859 — cli.py — INFO — connect:128 — Options: Namespace(servername=None, fastest=False, random=False, cc=None, sc=False, p2p=False, tor=False, protocol=None, help=False)
2022-04-28 03:59:43,968 — cli_dialog.py — INFO — start:59 — Selected country: "United States"
2022-04-28 03:59:48,192 — cli_dialog.py — INFO — start:63 — Selected server: "US-FREE#24"
2022-04-28 03:59:49,087 — cli_dialog.py — INFO — start:67 — Selected protocol: "udp"
2022-04-28 03:59:53,902 — cli_wrapper.py — INFO — _connect:485 — Dbus response: {<ConnectionStartStatusEnum.STATE: 'state'>: <VPNConnectionStateEnum.IS_ACTIVE: 5>, <ConnectionStartStatusEnum.MESSAGE: 'message'>: 'Successfully connected to ProtonVPN.', <ConnectionStartStatusEnum.REASON: 'reason'>: <VPNConnectionReasonEnum.NOT_PROVIDED: 1>}
2022-04-28 03:59:57,697 — cli.py — INFO — __init__:17 — 
-------------------------------------------------

-----------	Initialized protonvpn-cli	-----------

-------------------------------------------------
2022-04-28 03:59:57,697 — cli.py — INFO — __init__:29 — ProtonVPN CLI v3.11.1 (protonvpn-nm-lib v3.8.0; proton-client v0.7.1)
2022-04-28 03:59:57,704 — cli.py — INFO — __init__:64 — CLI command: Namespace(command='d', version=False, help=False, get_logs=False)
2022-04-28 04:00:08,039 — cli.py — INFO — __init__:17 — 
-------------------------------------------------

-----------	Initialized protonvpn-cli	-----------

-------------------------------------------------
2022-04-28 04:00:08,039 — cli.py — INFO — __init__:29 — ProtonVPN CLI v3.11.1 (protonvpn-nm-lib v3.8.0; proton-client v0.7.1)
```
The fix done on `protonvpn-nm-lib` is taken from #129333. Without it, ProtonVPN CLI is not able to find some libraries from NetworkManager

Also, as the previous unofficial version (2) performs the connection through OpenVPN instead of NetworkManager (which does not require root), I am naming it `protonvpn-cli2`. Both are working as intended.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/170726
base-commit: 3091ea820f08c0125083286b8dcbefdcff4075ee
