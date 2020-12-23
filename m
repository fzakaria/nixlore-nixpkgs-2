From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] erlang: make systemdSupport overridable
Date: Wed, 23 Dec 2020 22:38:32 +0000
Message-ID: <107500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107500
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
systemd is a pretty large dependency, and it would be nice to have a "minimal" erlang closure for some scenarios like docker images.

cc @NobbZ

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
$ nix path-info -Sh ./result # master
/nix/store/787qlzbhx2zr8mdpw7w3mjq2yid5wmb1-erlang-22.3	 415.9M
$ nix path-info -Sh ./result # This PR
/nix/store/s38hj41hxivrghypgrvr3fiz9krvicdy-erlang-22.3	 305.9M

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107500
base-commit: 9f371adb3d2469b29a3e7bb9cc5e97c79b103a32
