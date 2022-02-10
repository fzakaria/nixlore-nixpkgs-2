From: "orangecms" <orangecms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kernel module from package chipsec missing from modprobable dir
Date: Thu, 10 Feb 2022 21:02:15 +0000
Message-ID: <159038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159038
X-GitHub-Login: orangecms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When installing `chipsec` and adding the module to `boot.extraModulePackages`, the module with the Python libs ends up in `/run/booted-system/kernel-modules/lib/python3.9/site-packages/drivers/linux/chipsec.ko`. It's not in `/.../kernel-modules/lib/modules/...`, so `modprobe` doesn't find it.

### Steps To Reproduce

When running e.g. `sudo chipsec_util reg read RomProtect0`, it yields
```
ERROR: Message: "Cannot find chipsec.ko module"
```

The same message is printed when `insmod`ding manually. Does chipsec try to reload it? No clue.

### Expected behavior

module should be found

### Notify maintainers

@JohnAZoidberg 👋 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

Sorry, too much to type, I do not log into GitHub on the machine I'm running NixOS on. Summary:

nix-env 2.6.0
NixOS 22.05 Quokka
Linux 5.16.7 x86

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159038
