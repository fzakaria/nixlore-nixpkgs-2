From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adjusting screen brightness in the elementary greeter does not work
Date: Sat, 10 Oct 2020 01:39:37 +0000
Message-ID: <100119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100119
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am installing NixOS on a new laptop and I decided to try elementary. Well, it doesn’t quite work yet (still looking into the issue), but I already noticed something minor and thought I'd report it before I forgot.

I don’t have the exact logs yet (because I’m just trying to get the laptop to work), but the idea is that I am trying to adjust screen brightness from the greeter and it does nothing. In `journalctl` there is a whole bunch of errors from `pkexec` which says:
```text
The value of the SHELL variable was not found the /etc/shells file [USER=root] [TTY=unknown] [CWD=/var/lib/lightdm] [COMMAND=/run/current-system/sw/bin/elementary-settings-daemon/gsd-backlight-helper <long drm/card0 path> <number>]
```
I think the idea here is that lightdm runs this helper as a login shell, so it needs to be listed in `/etc/shells`. Therefore, my guess would be to try to add this long path to `environment.shells` in the pantheon module.

**Notify maintainers**

cc @worldofpeace, I guess

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100119
