From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacsWithPackages: prevent the UI showing prematurely during startup
Date: Thu, 25 Feb 2021 13:53:54 +0000
Message-ID: <114364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114364
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This change makes the Emacs wrapper script avoid displaying echo area messages during startup. This helps prevent split second UI glitches early in the startup process. The messages itself will still be logged and therefore will not hamper inspection for debugging purposes.

Here are some screenshots to demonstrate the UI glitches:

NixOS, GNOME
This is how it looks for a split second during startup:

![Screenshot from 2021-02-25 22-20-59](https://user-images.githubusercontent.com/7343721/109162410-85a98080-77bb-11eb-8e0e-9fab5fb554dd.png)

This is how it looks after startup has completed:
![Screenshot from 2021-02-25 22-50-40](https://user-images.githubusercontent.com/7343721/109162803-fb155100-77bb-11eb-8a54-f0c061888e9f.png)

macOS
This is how it looks for a split second during startup:
https://user-images.githubusercontent.com/7343721/109161525-8261c500-77ba-11eb-95e5-ab6a536bf3d8.png

This is how it looks after startup has completed:
https://user-images.githubusercontent.com/7343721/109161618-9e656680-77ba-11eb-9242-ed1ab5acba01.png

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/114364
base-commit: e184ac7045fd456ffa789940ed0caa7011a824a8
