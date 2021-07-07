From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/thelounge: private -> public
Date: Wed, 07 Jul 2021 16:49:19 +0000
Message-ID: <129559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129559
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`services.thelounge.private` not taking into effect with, systemd logs saying it's an unknown option.
```
Jul 07 23:53:42 superfluous systemd[1]: Started The Lounge web IRC client.
Jul 07 23:53:42 superfluous thelounge[305760]: 2021-07-07 15:53:42 [WARN] Unknown key "private", please verify your config.
Jul 07 23:53:42 superfluous thelounge[305760]: 2021-07-07 15:53:42 [WARN] Config file owner does not match the user you are currently running The Lounge as.
Jul 07 23:53:42 superfluous thelounge[305760]: 2021-07-07 15:53:42 [WARN] To prevent any issues, please run thelounge commands as the correct user that owns the config folder.
Jul 07 23:53:42 superfluous thelounge[305760]: 2021-07-07 15:53:42 [WARN] See https://thelounge.chat/docs/usage#using-the-correct-system-user for more information.
Jul 07 23:53:43 superfluous thelounge[305760]: 2021-07-07 15:53:43 [INFO] The Lounge v4.2.0 (Node.js 14.17.3 on linux x64)
Jul 07 23:53:43 superfluous thelounge[305760]: 2021-07-07 15:53:43 [INFO] Configuration file: /var/lib/thelounge/config.js
Jul 07 23:53:43 superfluous thelounge[305760]: 2021-07-07 15:53:43 [INFO] Available at http://[::]:9000/ in private mode
Jul 07 23:53:43 superfluous thelounge[305760]: 2021-07-07 15:53:43 [INFO] New VAPID key pair has been generated for use with push subscription.
Jul 07 23:53:43 superfluous thelounge[305760]: 2021-07-07 15:53:43 [INFO] There are currently no users. Create one with thelounge add <name>.
```
It seems that the config option has been renamed to `public` in later versions of The Lounge, but the module wasn't updated.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [x] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129559
base-commit: 2ae06932dc9e2613a6891180510ace21db2645a3
