From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-generate-config doesn't "respect" mount options
Date: Mon, 15 Nov 2021 20:06:18 +0000
Message-ID: <146177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146177
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
#### Backstory
I got a System76 Lemur Pro from work which I installed NixOS on as soon as i got it and it's been running great, but every now and then I would have issues with coreboot not recognizing my boot drive(s). I mirror boot between 2 nvme disks.

I opened a System76 support ticket, but they have a hard time supporting a system that isn't Ubuntu or Pop!OS, which is reasonable.

So i was thinking, why have i never had this issue with my desktop that's also running NixOS, what's the issue?

I figured it might be hibernation, but I couldn't be certain. And since i run both my kernels and EFI on fat32 (oops, my fault) i figured it might be related to this particularly simple filesystem not behaving as I want it to. And since we NixOS people rebuild Grub a lot more than most other people i figured i just wrap nixos-rebuild switch into a bash function to call sync on /boot and /boot-fallback.

Now the issues disappeared, and I was happy for awhile. But then I figured, this can't be how this should be solved, I mean really?

So i looked into this a bit more and found a vfat mount option called "flush" which supposedly flushes data to disk sooner than normal. Which i guess could be important for a filesystem like fat32. Then i removed my wrapper function and kept using NixOS, since then i haven't lost my bootloader a single time (Previously when I lost it i booted a NixOS USB, mounted everything back up manually and did a nixos-install, rebooted and it all worked again.

Now i have no hard proof that this was the problem, but I haven't experienced the issue since and that's good enough for me.

I also tried setting the installasremoveable boot setting, which supposedly should make coreboot ignore efi variables and boot straight away as soon as it finds the efi file, this didn't help either which further supports my hypothesis.

So today i figured, since i added the flush mount option to my nixos config I'd see what ```nixos-generate-config --dir=/tmp``` does, and it seems like it doesn't respect my "flush" option.

#### The bug(maybe)
nixos-generate-config doesn't respect mount options, not sure if this is a feature or not. But for inexperienced users like myself this was a PITA until i figured "all of this" out.

#### Considerations
What makes me question myself is why I can't find any issues related to this, I imagine loads of people run NixOS on their laptop with a setup somewhat similar to mine (because they didn't know better when partitioning they accidentally but their initrd on fat32 along with the efi). But I can't seem to find any issues related to bootloaders disappearing out of nowhere.

I do have 40GB RAM (weird setup, 8GB soldered, 32GB DIMM). So hibernation sometimes takes awhile and keeps the disks quite busy. But I imagine loads of people are more extreme than myself here. (Funny side note, the system usually boots faster cold than resume from hibernation)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Mount filesystems with some options
2. nixos-generate-config --dir=/tmp
3. cat /tmp/hardware-configuration.nix | grep "fileSystems\." -A 4
4. Doesn't have my mount options

### Expected behavior
Well, I would expect it to respect my mount options, after looking at /proc/self/mountinfo i realize that this might not be very simple, it's quite the string for each filesystem entry.

I would go as far as suggesting that the efi partition (whichever it is) is always generated with the flush option to help beginners (like myself) not go looking for their bootloaders.

### Additional context
https://gist.github.com/Lillecarl/77fff953aa6e4fb0f4c66413eb3eb7ab configuration.nix

https://gist.github.com/Lillecarl/677b2fc0def139e9c40ecf3395e21a5d hardware-configuration.nix

### Notify maintainers

@worldofpeace
@Mic92
@matthewbauer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.78, NixOS, 21.05.4114.195d5816cdd (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"unstable-21.11pre330462.2fa862644fc, nixos-hardware, nixos-21.05.4114.195d5816cdd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  nixos-install-tools
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146177
