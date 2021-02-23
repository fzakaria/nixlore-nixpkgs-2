From: "xunam" <xunam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd user configuration broken after system update, makes session fail
Date: Tue, 23 Feb 2021 16:52:32 +0000
Message-ID: <114140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114140
X-GitHub-Login: xunam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When enabling user services with `systemctl --user enable`, symlinks are created in the user's home directory to files in the Nix store. If an upgrade changes the versions of the services, the symlinks may break, making the user instance of systemd unable to start. As a consequence, dbus is not started and various services stop working.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable a user service, e.g. `systemctl --user enable redshift`
2. Upgrade NixOS to a version with a different derivation for `systemd`
3. Collect garbage with `nix-collect-garbage -d`
4. Log out and try to log back in.

**Expected behavior**
User session starts, possibly with some user services missing.

**Screenshots**
Not applicable.

**Additional context**
My default environment is Sway started from GDM and this bug makes the session unable to start: after entering my password, I am thrown back to the login screen. I can still log in with a Gnome session but anything that requires DBus is non functional.

I don't know exactly which symlink is the problem here. I had the following broken links in `~/.config/systemd/user/`:
- `default.target` points to `/nix/store/XXXX-systemd-246.6/example/systemd/user/default.target`
- `redshift.service` and `default.target.wants/redshift.service` both point to the same `/nix/store/XXXX-unit-redshift.service/redshift.service`
I didn't try to fix only `default.target`.

Obviously these links are not seen by the garbage collector and this should be fixed somehow.

Besides, the fact that it prevents the session from starting suggests a issue with systemd upstream.

**Notify maintainers**

Should I notify @andir @edolstra @flokli as maintainers of the `systemd` package?

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.99, NixOS, 20.09.3246.d4189f68fdb (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(manu): `"nixpkgs-21.05pre271812.58c19a2b0bb"`
 - channels(root): `"nixos-20.09.3246.d4189f68fdb"`
 - nixpkgs: `/home/manu/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114140
