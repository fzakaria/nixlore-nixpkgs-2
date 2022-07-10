From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add `bash` to netdata service path
Date: Sun, 10 Jul 2022 23:28:17 +0000
Message-ID: <181021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181021
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `bash` binary is needed for running some plugins, notably the alarm notify plugins. If the binary isn't in the path, alarms notifications aren't sent and the netdata error log instead contains `/usr/bin/env: 'bash': No such file or directory`.

I'd like for this change to be backported to 22.05 if possible.
###### Description of changes
Adds the `bash` package to the systemd service path.

###### Things done
I tested this by setting `systemd.services.netdata.path = [ pkgs.bash ];` in my system's `/etc/nixos/configuration.nix`, which should have the same result.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/181021
base-commit: c196afc04e3be2566dbbd12cef3b0f0aadbe9b31
