From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.tmpOnTmpfs broken by recent nixos-unstable update
Date: Sun, 17 Jan 2021 09:01:18 +0000
Message-ID: <109609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109609
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating `nixos-unstable` to 257cbbcd3ab, my system no longer boots correctly. The issue appears to be

    boot.tmpOnTmpfs = true;

in `configuration.nix`. This is what syslog has to say:

~~~~
systemd[1]: Mounting /tmp...
mount[1428]: mount: /tmp: special device tmpfs does not exist.
systemd[1]: tmp.mount: Mount process exited, code=exited, status=32/n/a
systemd[1]: tmp.mount: Failed with result 'exit-code'.
systemd[1]: Failed to mount /tmp.
~~~~~

So apparently the init ram disk has lost the ability to use the `tmpfs` file system?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109609
