From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop: random crash with "stack smashing detected" in logs
Date: Fri, 17 Dec 2021 21:46:58 +0000
Message-ID: <151133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151133
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using Telegram earlier and it suddenly crashed. Looking at the `journalctl` logs, it seems it accidentally smashed the stack and it caused a SIGABRT. I have compiled a bit of info about this, and it seems `jemalloc` may be the "culprit": Telegram developers recommend compiling jemalloc using Clang instead of GCC to avoid this issue.

https://github.com/telegramdesktop/tdesktop/issues/16673
https://bugs.archlinux.org/task/71745

### Version
Happens with `telegram-desktop` version `3.1.11`.

### Possible fixes
Using a jemalloc version compiled with Clang should solve the issue, as it did for Arch Linux. I don't think it's a high priority nonetheless since otherwise it seems fairly stable, but it could be something worth looking into.

### Maintainers
Tagging @oxalica, @primeos, @VergeDX

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151133
