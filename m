From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] unbound refactor the unit & add systemd support
Date: Tue, 20 Oct 2020 21:56:48 +0000
Message-ID: <101218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101218
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

This is motivated due to the current nasty state of the module and the uncertain startup state unbound might be in during boot-up on NixOS. It is somewhat related to #99901 as that might improve the situation around ACME during systemd switches (where the unbound unit was changed).

###### Things to be done

- [x] write a NixOS VM test to verify it still works
- [x] add a symlink pointing to the conf at `/etc/unbound/unbound.conf`. This will improve the `unbound-control` usability, we won't need to explicitly point to the config through the `-c` arg.
- [x] provide a module system option for the control socket (it should default to a root/unbound only unix socket; if configured)
- [x] write changelog entries
- [ ] remove the remaining FIXME's and squash some more.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101218
base-commit: 5eaf0d0d33c9926a98984bb1f0c43f44e0db5100
