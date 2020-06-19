From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Restructure acme module
Date: Fri, 19 Jun 2020 19:40:21 +0000
Message-ID: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes #86184, closes #62958, closes #18440, closes #89502
Triggered by #84633

Rewriting the acme module since there was too much stuff carried over from when simp-le was used and the requirements have changed dramatically for lego.

- Use an acme user and group, allow group override only
- Use hashes to determine when certs actually need to regenerate
- Avoid running lego more than necessary
- Harden permissions
- Support "systemctl clean" for cert regeneration
- Support reuse of keys between some configuration changes
- A new `acme-finished-${cert}.target` which can be relied on as an indicator that cert renewal is completed.
- Reload services for apache and nginx which are triggered when certs are renewed (this replaces the old postRun hooks which required root).
  - Note I removed RemainAfterExit from the nginx-config-reload service. I don't see this causing any issues.
  - I actually did a bit of syncing between nginx and apache modules. I'm an apache user myself.
- Stopped using full.pem in sslCertificateFile for both web servers. It's not correct, it should be fullchain, and the key should be loaded separately.


TODO:

- ~Solve for the fact that root currently owns all certs~ Added a migration service to fix permissions
- ~Check validMinDays in the start script against cert mtime~ Bad idea because selfsigned certs might be there
- ~Add a note about multiple account creation and emails~ Done
- ~Migrate extraDomains to a list~ Done
- ~Deprecate user option~ Done, along with activationDelay
- ~Set up selfsigned certs, consider using minica~ Done. Way nicer than the old method. Split into 2 services to avoid race conditions.
- ~Update tests~

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91121
base-commit: bf72d1bc7dab60cef8f4348ae88d41edaafe95d3
