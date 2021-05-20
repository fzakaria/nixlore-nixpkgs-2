From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] maubot: init at 0.1.1
Date: Thu, 20 May 2021 02:49:57 +0000
Message-ID: <123760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123760
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/maubot/maubot is a pretty versatile Matrix Bot written in Python and based on python-mautrix. It uses a plugin architecture to add more functionality, although I have not packaged any plugins yet and haven't looked into how they integrate.

It ticks the bot for GitHub Webhook integration and karma bot at least.

This introduces the pyinquirer dependency, which is a bit undermaintained and requires me to introduce the existing python2Packages.prompt_toolkit1 package into the python3 packageset.

I tried to add a passthru test, but there is no `--version` flag and all other commands either interactive or end in an error, that no server was configured yet.
```
❯ ./result/bin/mbc auth
? Homeserver  
```
I think this bot could be useful in improving our matrix experience.

**I have not tested this beyond verifying it doesn't crash on any of the CLI commands. We don't need to merge it, if we think it is not what we are looking for.**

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123760
base-commit: 5b511ca6f33ac0a5b0eda435e05aa4465d1ee79c
