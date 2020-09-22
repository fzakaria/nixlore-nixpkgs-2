From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 20.09: allow hardware.u2f to be superfluously set, to ease staged migrations
Date: Tue, 22 Sep 2020 10:02:30 +0000
Message-ID: <98456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98456
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am performing a staged upgrade of my machines from 20.03 to 20.09: one machine at a time.

My machines all use a common module, which sets `hardware.u2f.enable = true`.

`hardware.u2f` is no longer used (as of https://github.com/NixOS/nixpkgs/pull/90343), and thus the existence of it is treated as a failed assertion.

Though I can see setting `hardware.u2f.enable = true` is useless on a 20.09 machine, it is convenient to set it, since it allows my 20.09 machines and 20.03 (soon to be deployed) machines to continue use my common module.

Concrete proposal:
* For 20.09, warn if hardware.u2f is set.
* For 21.03, error if hardware.u2f is set.

This then allows fleets of machines to be upgraded in a staged manner (one machine at a time), and still preserve's NixOS's goal of deprecating superfluous options.

**To Reproduce**
1. Have two 20.03 machines (A,B), that each use a common module that sets `hardware.u2f.enable = true`
1. Set A to use 20.09 (ba0bd29a1aef66a67b50f377413b05ae402f4fc3 is what I'm using)
1. Build A

**Expected behavior**
A is able to build against 20.09, but a warning is output that `hardware.u2f` is superfluous.
B is able to build against 20.03 (since hardware.u2f is useful on 

**Actual behaviour**
```
Failed assertions:
- The option definition `hardware.u2f' in `/blah/blah/blah/common.nix' no longer has any effect; please remove it.
The U2F modules module was removed, as all it did was adding the
udev rules from libu2f-host to the system. Udev gained native support
to handle FIDO security tokens, so this isn't necessary anymore.
```

**Notify maintainers**
@flokli 

**Metadata**
I'm using commit ba0bd29a1aef66a67b50f377413b05ae402f4fc3 as my nixos 20.09 version.

Maintainer information:
```yaml
attribute: udev
module: hardware
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98456
