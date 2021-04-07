From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab: 13.9.4 -> 13.10.2
Date: Wed, 07 Apr 2021 15:09:43 +0000
Message-ID: <118736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118736
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update GitLab to the latest version.

See [13.10](https://about.gitlab.com/releases/2021/03/22/gitlab-13-10-released/), [13.10.1](https://about.gitlab.com/releases/2021/03/31/security-release-gitlab-13-10-1-released/) and [13.10.2](https://about.gitlab.com/releases/2021/04/01/gitlab-13-10-2-released/) for changes.

Note that the main project `Gemfile` had to be manually edited, since they use a vendored fake version of `mimemagic` due to its [licensing issue](https://www.theregister.com/2021/03/25/ruby_rails_code/). Since that issue is now fixed, I've replaced the fake with the real one and hope they will too in a future release.

cc @jslight90

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118736
base-commit: c91da29544712dae558eca24f11fc3396e779f6d
