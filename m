From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/locale: set TZ to :/etc/localtime
Date: Thu, 18 Feb 2021 06:56:23 +0000
Message-ID: <113555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113555
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This rebases https://github.com/NixOS/nixpkgs/pull/23078.

This prevents glibc from calling stat() every time localtime() is called, which could be a significant performance problem if /etc is on an NFS filesystem.

For systemd services, we point TZ to the actual time zone file instead of the /etc/localtime symlink so that systemd services are restarted if the time zone is changed.

Note that Go supports this feature from 1.16, so backporting https://github.com/golang/go/commit/58fe2cd4022c77946ce4b598cf3e30ccc8367143 to 1.14 and 1.15 might be needed. Any opinions?
Also, it would be appropriated if you could report any programming languages not working with it. I confirmed that Python supports it and many others should be fine as long as they use libc routines to handle timezones.

Fixes https://github.com/NixOS/nixpkgs/issues/23053
Closes https://github.com/NixOS/nixpkgs/pull/23078

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/113555
base-commit: 4ef6da455e926b87d1923c324306e9dc1da8e371
