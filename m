From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: Reboot if needed to keep kernel and userland in sync with `switch-to-configuration`
Date: Wed, 03 Aug 2022 15:53:35 +0000
Message-ID: <185030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185030
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `switch-to-configuration` has these options:
```
switch:       make the configuration the boot default and activate now
boot:         make the configuration the boot default
```
So one has a choice to do a switch:
1. Switch without rebooting, hope new userland doesn't require new kernel
2. Set new default bootloader entry and then reboot

For a personal machine, (1) is probably fine, but for automated deployments, mixing and matching kernels and userlands is a potential source of bugs, the deploying of something that wasn't exactly tested, etc. No surprise this would be undesirable.

(2) is still subpar however, as an unconditional reboot when the kernel *isn't* changing is wasteful downtime.

The best of both worlds is something like

```bash
/nix/var/nix/profiles/system/bin/switch-to-configuration boot
booted="$(readlink /run/booted-system/{initrd,kernel,kernel-modules})"
built="$(readlink /nix/var/nix/profiles/system/{initrd,kernel,kernel-modules})"
if [ "$booted" = "$built" ]; then
  /nix/var/nix/profiles/system/bin/switch-to-configuration switch
else
  /run/current-system/sw/bin/shutdown -r +1
fi
```

But it isn't nice to put this in downstream code when it's unclear which of those interfaces are stable between NixOS versions.

Can we instead put this functionality directly in `switch-to-configuration` so this sort of deployment can be done with a good stability guarantee?

If `/run/current-system/sw/bin/shutdown -r +1` isn't a sufficiently "canonical" way to reboot, we could also just do
```bash
...
return [ "$booted" = "$built" ]
```
and let the caller perform the right action with using the status code.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185030
