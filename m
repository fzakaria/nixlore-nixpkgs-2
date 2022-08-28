From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pgadmin4: 6.12 -> 6.13, add email module options
Date: Sun, 28 Aug 2022 08:44:13 +0000
Message-ID: <188575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188575
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #191511

###### Description of changes

Update of pgadmin to the current release. [Changelog](https://www.pgadmin.org/docs/pgadmin4/latest/release_notes_6_13.html).

With this update the tests I had to deactivate could be re-activated. Unfortunately, a new test fails now (`pgadmin.browser.tests.test_change_password.ChangePasswordTestCase`). Tracked in upstream bug report [here](https://redmine.postgresql.org/issues/7648).

I tested the password change routine from the UI and noticed that pgadmin4 requires a working SMTP setup for password changes. This isn't new, I just haven't noticed it before. So in order to test the password change UI, I added the email options to the nixos module. Theoretically, one could also just use `services.pgadmin.settings` but then the password would be in the store.

With the options added I ran some tests and password change works as expected. The alternative to the email setup is to delete the `/varlib/pgadmin` folder and let `preStart` re-initialize pgadmin. But then all the settings are lost.
Another alternative is to edit the `/var/lib/pgadmin/pgadmin4.db` sqlite database.

As I said, this isn't new, but maybe noteworthy for folks who want to change their password in the future.

My VM test setup looks like:
```
services.pgadmin = {
enable = true;
initialEmail = "bruh@localhost.de";
initialPasswordFile = pkgs.writeText "pw" "bruh2012!";
emailServer = {
  enable = true;
  address = "mailserver.com";
  useSSL = true;
  port = 465;
  username = "my-username";
  sender = "my-email";
  passwordFile = pkgs.writeText "email_pw" "my-supersecret-password";
};
settings = {
  MAIL_DEBUG = true;
};
};
```
Also, I added my workflow for updating pgadmin as a script  for better reproducibility.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [x] Tested the new NixOS options in a VM.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188575
base-commit: 000095e1efc3de1e146e289f9a5e4438e947f4bc
