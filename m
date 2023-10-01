From: "netbrain" <netbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libvirt: add mdevctl to path
Date: Sun, 01 Oct 2023 11:46:47 +0000
Message-ID: <258379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258379
X-GitHub-Login: netbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added mdevctl to path of libvirt.

without it you get:

```
❯ virsh nodedev-define vgpu-test.xml
error: Failed to define node device from 'vgpu-test.xml'
error: Cannot find 'mdevctl' in path: No such file or directory
```

On my system this works when adding:
`systemd.services.libvirtd.path = [ pkgs.mdevctl ];`

Not sure if this is the way to fix it, but i'ts a starting point for discussion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/258379
base-commit: f92d15a885df7fadd9b46ef784eead3999987077
