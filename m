From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.9.4 -> 1.9.5
Date: Sat, 16 Sep 2023 12:22:54 +0000
Message-ID: <253255.c1722218943@nixpkgs.nixlore.dev>
In-Reply-To: <253255@nixpkgs.nixlore.dev>
References: <253255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253255#issuecomment-1722218943
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do tests also hang for someone else? For me it get stuck with this log:

```
machine # [   57.846436] systemd[1]: Finished Networking Setup.
machine # [   57.846975] systemd[1]: Starting Extra networking commands....
machine # [   57.868905] dbus-daemon[586]: [system] Successfully activated service 'org.freedesktop.UDisks2'
machine # [   57.870991] systemd[1]: Started Disk Manager.
machine # [   57.914309] udisksd[859]: Acquired the name org.freedesktop.UDisks2 on the system message bus
machine # [   58.039082] systemd[1]: Finished Extra networking commands..
machine # [   58.045809] systemd[1]: Reached target Network.
machine # [   58.047551] systemd[1]: Reached target Network is Online.
machine # [   58.048620] systemd[1]: Starting Permit User Sessions...
machine # [   58.721310] systemd[1]: Finished Permit User Sessions.
machine # [   58.728688] systemd[1]: Started Getty on tty1.
machine # [   58.729923] systemd[1]: Reached target Login Prompts.
machine # [   58.731032] systemd[1]: Reached target Multi-User System.
machine # [   60.009237] gnome-desktop-testing-runner[718]: Executing: fwupd/fwupdmgr.test
machine # [   64.676616] fwupd[843]: 12:21:16.230 FuMain               Daemon ready for requests (locale en_US.UTF-8)
machine # [   65.007275] gnome-desktop-testing-runner[718]: Executing: fwupd/fwupdmgr.test
machine # [   65.086799] dbus-daemon[586]: [system] Successfully activated service 'org.freedesktop.fwupd'
machine # [   65.088672] systemd[1]: Started Firmware update daemon.
machine # [   65.089495] systemd[1]: Startup finished in 4.756s (kernel) + 1min 332ms (userspace) = 1min 5.089s.
machine # [   65.385055] fwupd[843]: 12:21:16.947 FuEngine             HSI attribute org.fwupd.hsi.Kernel.Lockdown (from linux_lockdown) had unknown result
machine # [   70.005442] gnome-desktop-testing-runner[718]: Executing: fwupd/fwupdmgr.test
machine # [   72.677713] fwupd[843]: 12:21:24.239 FuEngine             HSI attribute org.fwupd.hsi.Kernel.Lockdown (from linux_lockdown) had unknown result
machine # [   75.006277] gnome-desktop-testing-runner[718]: Executing: fwupd/fwupdmgr.test
machine # [   80.008269] gnome-desktop-testing-runner[718]: Executing: fwupd/fwupdmgr.test
machine # [   83.705640] fwupd[843]: 12:21:35.267 FuEngine             HSI attribute org.fwupd.hsi.Kernel.Lockdown (from linux_lockdown) had unknown result
machine # [   84.298534] gnome-desktop-testing-runner[718]: PASS: fwupd/fwupdmgr.test
machine # [   85.001558] gnome-desktop-testing-runner[718]: Executing: fwupd/fwupd.test
machine # [   88.644164] gnome-desktop-testing-runner[718]: PASS: fwupd/fwupd.test
machine # [   90.001865] gnome-desktop-testing-runner[718]: Executing: fwupd/fwupdmgr-p2p.test
machine # [   91.824150] gnome-desktop-testing-runner[718]: PASS: fwupd/fwupdmgr-p2p.test
machine # [   91.855388] gnome-desktop-testing-runner[718]: SUMMARY: total=3; passed=3; skipped=0; failed=0; user=0.4s; system=0.4s; maxrss=14976
```
