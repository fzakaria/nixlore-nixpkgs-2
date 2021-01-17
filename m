From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: X11 crash with Linux 4.4
Date: Sun, 17 Jan 2021 11:55:45 +0000
Message-ID: <109619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109619
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When enabling the 4.4 kernel, X11 does not start.
```
Jan 17 00:41:57 gaming systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 2.
Jan 17 00:41:57 gaming systemd[1]: Stopped X11 Server.
Jan 17 00:41:57 gaming systemd[1]: Starting X11 Server...
Jan 17 00:41:58 gaming systemd[1]: Started X11 Server.
Jan 17 00:41:58 gaming kernel: thermal LNXTHERM:00: registered as thermal_zone1
Jan 17 00:41:58 gaming kernel: ACPI: Thermal Zone [TZ10] (17 C)
Jan 17 00:41:58 gaming kernel: thermal LNXTHERM:01: registered as thermal_zone2
Jan 17 00:41:58 gaming kernel: ACPI: Thermal Zone [TZ00] (28 C)
Jan 17 00:41:58 gaming systemd[1]: display-manager.service: Main process exited, code=exited, status=1/FAILURE
Jan 17 00:41:58 gaming systemd[1]: display-manager.service: Failed with result 'exit-code'.
Jan 17 00:41:58 gaming yy8j672vh20dgxbd8mmzzrc8p8zdzik7-merge-syncthing-config[1439]: curl: (7) Failed to connect to 127.0.0.1 port 8384: Connection refused
Jan 17 00:41:58 gaming systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 3.
Jan 17 00:41:58 gaming systemd[1]: Stopped X11 Server.
Jan 17 00:41:58 gaming systemd[1]: display-manager.service: Start request repeated too quickly.
Jan 17 00:41:58 gaming systemd[1]: display-manager.service: Failed with result 'exit-code'.
Jan 17 00:41:58 gaming systemd[1]: Failed to start X11 Server.
Jan 17 00:41:58 gaming systemd[1]: display-manager.service: Triggering OnFailure= dependencies.
Jan 17 00:41:58 gaming systemd[1]: Starting Terminate Plymouth Boot Screen...
Jan 17 00:41:58 gaming systemd[1]: plymouth-quit.service: Succeeded.
Jan 17 00:41:58 gaming systemd[1]: Finished Terminate Plymouth Boot Screen.
```
**To Reproduce**
Steps to reproduce the behavior:

`boot.kernelPackages = pkgs.linuxPackages_4_4;`

**Expected behavior**
X11 starts as with any other kernel version. Maybe we should remove it when it's broken.

**Additional context**
Pantheon Desktop

Full config.: https://codeberg.org/davidak/nixos-config/src/commit/26ba1313d71ee74b71058e5d9a472078583b8ccb/machines/gaming/configuration.nix (with some changes)

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

I can't since it don't boot. But the NixOS version was 20.09.2624.1eff582e7ea.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109619
