From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdb: add support for debuginfod
Date: Tue, 09 Feb 2021 03:31:01 +0000
Message-ID: <112455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112455
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds support for gdb to grab debuginfo off a debuginfod

see #112454

gdb will issue requests like:
```
GET /buildid/d62d19ec82fe63de07f367941445bd9f658a5312/debuginfo HTTP/1.1
Host: localhost:1234
Accept: */*
Accept-Encoding: deflate, gzip
User-Agent: elfutils/0.180,Linux/x86_64,nixos/21.03.git.dfd114708a5
```
To the url specified in DEBUGINFOD_URLS environment variable.

We can then defer that to nix-locate and nix-store like:
```
$ nix-locate d6/2d19ec82fe63de07f367941445bd9f658a5312.debug
glibc.debug                                      79,104 x /nix/store/a91mg1lzassyjqk6sffl8181ci9bjg5z-glibc-2.32-35-debug/lib/debug/.build-id/d6/2d19ec82fe63de07f367941445bd9f658a5312.debug
```
That would download on-demand the debug symbols.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112455
base-commit: be5900461963d38fc5eb0e12b40e7db112902b72
