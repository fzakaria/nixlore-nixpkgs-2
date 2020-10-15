From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodePackages: init sass clubhouse-cli makam inliner undollar (combine several PRs)
Date: Thu, 15 Oct 2020 14:36:00 +0000
Message-ID: <100606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100606
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is my attempt to help with the issue (and potential, temporary solution) described in [this Discourse thread](https://discourse.nixos.org/t/call-for-nodepackages-maintainers/9176/23).

Every time someone changes the NodeJS package list and generates a new `.json` file, it results in merge conflicts for subsequent NodeJS package list modifications, since they all affect the same file.

What I did was manually go through some PRs, copy their changes but skipping the `.json` file changes and then I just ran `generate.sh` once. I included all authors through [co-authoring](https://docs.github.com/en/free-pro-team@latest/github/committing-changes-to-your-project/creating-a-commit-with-multiple-authors).

These are the PRs that I combined:

- https://github.com/NixOS/nixpkgs/pull/64566
- https://github.com/NixOS/nixpkgs/pull/65006
- https://github.com/NixOS/nixpkgs/pull/63935
- https://github.com/NixOS/nixpkgs/pull/67703
- https://github.com/NixOS/nixpkgs/pull/77705

I haven't done any testing yet since I'm kinda still at work so I'd go through the checklist later, in case this approach here is considered worth doing.

I think this approach is easy to automate. Just go through a list of PRs, get their diffs, apply them but skipping the `.json` changes, accumulate the commit authors while doing so and then generate the `.json` files once.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100606
base-commit: e7add4afc1615e12474a79098b897e11686953b7
