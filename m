From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pipewire-pulse: Do not try to execute pactl(1)
Date: Tue, 14 Jun 2022 20:55:36 +0000
Message-ID: <177678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177678
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program is not in pipewire-pulse.service's PATH, so it always fails
to execute it.

I have no clue as to why this would be needed or wanted, but sound just
works with pipewire (and KDE/Plasma) on NixOS.

Noticed by looking at `journalctl -p 0..4`:
```
Jun 14 17:16:39 <hostname> pipewire-pulse[9091]: pw.conf: execvp error 'pactl': No such file or directory
```
@jtojnar @Kranzes @jansol

---
GitHub: https://github.com/NixOS/nixpkgs/pull/177678
base-commit: 9ef09e06806e79e32e30d17aee6879d69c011037
