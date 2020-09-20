From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nextcloud: 19.0.1 -> 19.0.3, deprecate/remove older versions
Date: Sun, 20 Sep 2020 17:25:11 +0000
Message-ID: <98333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98333
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes #97751.

ChangeLogs:

* https://nextcloud.com/changelog/#19-0-3
* https://nextcloud.com/changelog/#18-0-9

Also removes `nextcloud17` and deprecates `nextcloud18` since both will be EOLed within the lifetime of 20.09[1]. While `nextcloud17` can be removed entirely now, `nextcloud18` must stay (and marked as insecure) to make sure that users from Nextcloud17 can seamlessly upgrade to `nextcloud19` on 20.09.

[1] https://docs.nextcloud.com/server/19/admin_manual/release_schedule.html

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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98333
base-commit: 46a9046f374937ea5118b429f08c79599d2c8ab5
