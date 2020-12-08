From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ExecStartPre can only be overridden, not modified
Date: Tue, 08 Dec 2020 01:08:44 +0000
Message-ID: <106307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106307
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I can't append a command to an existing `ExecStartPre`, if the existing one is configured using `systemd.services.<name>.preStart`. See https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L264-L267

This is a problem because I would like to customize the pre-start script for `nginx`. According to [this page](https://www.freedesktop.org/software/systemd/man/systemd.service.html#id-1.8.3.6.2.4) it's possible to run individual scripts in a systemd service with heightened privileges. In this case, I want to ensure that a certificate file is chowned to the nginx user.

**To Reproduce**
Steps to reproduce the behavior:
1. `services.nginx.enable = true;`
2. `systemd.services.nginx.serviceConfig.ExecStartPre = "/bin/bash -c 'echo Hello, world'"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106307
