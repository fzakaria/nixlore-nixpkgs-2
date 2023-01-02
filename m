From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin.builder: Instruct user not to disable firewall
Date: Mon, 02 Jan 2023 19:24:33 +0000
Message-ID: <208792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208792
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that it's not necessary to disable the firewall because `qemu` by default binds to all ports (`0.0.0.0`), including `127.0.0.1`.

Ideally, we would configure `qemu` to bind to `127.0.0.1` so that the user would not even be prompted to disable their firewall, but that doesn't work for unprivileged services on macOS.

You heard that right.  On macOS an unprivileged service can bind to `0.0.0.0:22` but not `127.0.0.1:22`. See:

https://developer.apple.com/forums/thread/674179

… so right now the lesser evil is just telling users to not disable the firewall rather than requiring them to run the script with `sudo`.

###### Description of changes

###### Things done

- Built on platform(s)
  - [x] aarch64-darwin
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208792
base-commit: 5c65b49816e32eb58f3320e6ad6e431ad19bed8b
