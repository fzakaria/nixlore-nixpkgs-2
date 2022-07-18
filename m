From: "DeskworkTrickster" <DeskworkTrickster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fusermount not handled in a wrapper
Date: Mon, 18 Jul 2022 16:30:05 +0000
Message-ID: <181969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181969
X-GitHub-Login: DeskworkTrickster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm mounting my restic cloud repository with `restic mount` in a user service (`systemd.user.services.<name>`). This relies on `fusermount`.
`fusermount` is not in the PATH within the environment, so i have to add `/run/wrappers` with `systemd.user.services<name>.path`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a user service and mount a restic repository

### Expected behavior
`fusermount` shuold be available in the environment.

### Notify maintainers
@mweinelt hope this is correct, since I'm still pretty new to NixOS.
Feel free to add the correct person if it's not you. :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181969
