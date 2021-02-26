From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] elk: 7.5.1 -> 7.11.1
Date: Fri, 26 Feb 2021 11:31:07 +0000
Message-ID: <114456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114456
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Package update and support for aarch64-linux, but unfortunately not a simple update. This requires touching a lot of related packages, most of which I'm not very familiar with. Hopefully I can at least I can get the ball rolling on the update.

Notably:

- Drops elasticsearch7-oss and kibana7-oss, since they're no longer distributed by upstream as of 7.11. We might be able to provide these under the SSPL, but they wouldn't fit into the current pull request.
- ~Breaks `search-guard` and `elasticsearch-lemmagen` plugins, which don't seem support elasticsearch 7.11.x yet.~ Plugins updated!

cc maintainers: @apeschar, @basvandijk, @wjlroe, @offlinehacker

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS (aarch64-linux and x86_64-linux)
   - [x] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114456
base-commit: 19a7f6b0599c900632c480d11170459e65c0aa53
