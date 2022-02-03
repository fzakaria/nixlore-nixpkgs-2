From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: semantic keys
Date: Thu, 03 Feb 2022 19:52:19 +0000
Message-ID: <158031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158031
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be a bit silly, but it's also something we could totally do if we want to. Currently, we use strings for `machine.send_key`, which are directly dumped into the QEMU command line. If you mess up here (wrong name for something, etc), you get a weird and hard-to-debug failure. 

The proposed change here is to add objects in scope for either all keys or only "special" keys, and a way to combine them (either via `-` or `.`). Example

```
# old:
machine.send_key("ctrl-alt-t")
# either:
machine.send_key(ctrl-alt-t)
# or:
machine.send_key(ctrl.alt.t)
```

This would allow us to fail earlier, resulting in an error when checking the script when you write something like `machine.send_key(control.alt.t)` instead of failing really late, making the debugging experience better.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158031
