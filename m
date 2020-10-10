From: "jeremypenner" <jeremypenner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: After upgrading from 20.03 to 20.09, mysql no longer starts
Date: Sat, 10 Oct 2020 19:55:33 +0000
Message-ID: <100177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100177
X-GitHub-Login: jeremypenner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In nixpkgs 20.09:
- `mysql-pre-start` tests for the existence of `/var/lib/mysql/mysql`; if it doesn't exist, it initializes mysql and creates `/var/lib/mysql/mysql_init`
- `mysqld` is started
- `mysql-post-start` tests for the existence of `/var/lib/mysql/mysql_init`; if it exists, it creates a new mysql superuser called `mysql` and deletes `/var/lib/mysql/mysql_init`.
- after this, `mysql-post-start` attempts to create any users defined in `services.mysql.ensureUsers` using the `mysql` user

In nixos 20.03, the `root` user is used for ensuring users and the `mysql` user is never created.

This means that after upgrading in-place, `mysql-post-start` attempts to create users, but can't connect and fails. This failure causes the `mysql` service to fail and `mysqld` to shut down.

This can be worked around by running `touch /var/lib/mysql/mysql_init` and restarting the service.

**To Reproduce**
Steps to reproduce the behavior:
1. Enable mysql on NixOS 20.03, with users configured in `services.mysql.ensureUsers`
2. Upgrade in place to NixOS 20.09

**Expected behavior**
`mysql` service starts cleanly.

**Notify maintainers**
@aanderse 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.69, NixOS, 20.09beta992.7badbf18c45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.03.2141.8b071be7512"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100177
