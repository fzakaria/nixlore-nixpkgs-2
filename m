From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slimserver fails to communicate with Spotify on Raspberry Pi 4
Date: Wed, 13 Jan 2021 11:49:10 +0000
Message-ID: <109270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109270
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After fixing the problems in #108617 (cf [this branch](https://github.com/NixOS/nixpkgs/compare/master...mfrischknecht:slimserver-Net-HTTPS-NB?expand=1)), the Spotify plugin for slimserver fails to run the Spotify helper binaries it ships with.

**To Reproduce**
Steps to reproduce the behavior:
1. Set up NixOS for a Raspberry PI 4 using the [images](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image_raspberrypi4.aarch64-linux) indicated by the [nixos wiki](https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi_4).
2. Apply the patch outlined in #108617 (cf [this branch](https://github.com/NixOS/nixpkgs/compare/master...mfrischknecht:slimserver-Net-HTTPS-NB?expand=1))
3. Set up `slimserver` (`services.slimserver.enable = true`).
4. After startup, `slimserver` will log the following error message (visible in `journalctl -u slimserver`):
    ```
   Plugins::Spotty::Helper::get (51) Didn't find Spotty helper application!
   Plugins::Spotty::Helper::get (52) Last error:
   sh: /var/lib/slimserver/cache/InstalledPlugins/Plugins/Spotty/Bin/arm-linux/spotty-hf: No such file or directory
   ```

   Additionally, in the "Plugins" tab of the settings page, the following text is visible:
   ```
   There has been a problem running the Spotty helper application. You might want to give the additional "Spotty Helper Application for ARMv8/aarch64 architecture" plugin a try.
   Operating system: Linux / aarch64-linux

   Helper Applications Folder:
   /nix/store/iif6k1ldrzlncbwf9fm89xgcgw1ss59z-lame-3.100/bin
   /nix/store/zpiq0sj3nlqz6pkq88f4vqixs5xwzgqp-flac-1.3.3-bin/bin
   /nix/store/ad4h1d0l2z1v05q0pvpsagqmqz6qd24d-faad2-2.10.0/bin
   /nix/store/6rr1y8q5zsy185ahabjzp81aqpfw0f39-sox-14.4.2/bin
   /nix/store/6f2a3df8l8z563ad3dib5bjpj9c28hyb-monkeys-audio-3.99-u4-b5/bin
   /nix/store/x2x9qzggq2vwyl0jn8kalcnqfiifisn8-wavpack-5.3.0/bin
   /nix/store/mc7s5nla8y7nr8x5j1yz1kmq8xh1bhcg-coreutils-8.32/bin
   /nix/store/5xiyazii9004aipigb5bp6rm6aqi4mak-findutils-4.7.0/bin
   /nix/store/qqa9c02q397zk1mqi2n8rd93ksm8xvh3-gnugrep-3.6/bin
   /nix/store/vjhx2pa94y87r50mfmkasf6cmrgff63y-gnused-4.8/bin
   /nix/store/7l8g3cahr0yiszwl3ca8aic59b8ap02v-systemd-247.2/bin
   /nix/store/7l8g3cahr0yiszwl3ca8aic59b8ap02v-systemd-247.2/sbin
   /usr/bin
   /var/lib/slimserver/cache/InstalledPlugins/Plugins/Spotty/Bin/aarch64-linux
   /var/lib/slimserver/cache/InstalledPlugins/Plugins/Spotty/Bin
   /var/lib/slimserver/cache/InstalledPlugins/Plugins/Spotty/Bin/arm-linux
   sh: ldd: command not found
   ```

On x64, I was able to set slimserver up accordingly and use the Spotify plugin without running into any issues.
When trying to run the correct binary directly from a shell, bash reports the same error:

```
[nixos@nixos:~/source/nix/nixpkgs]$ /var/lib/slimserver/cache/InstalledPlugins/Plugins/Spotty/Bin/aarch64-linux/spotty 
-bash: /var/lib/slimserver/cache/InstalledPlugins/Plugins/Spotty/Bin/aarch64-linux/spotty: No such file or directory
```

OTOH, this works on x64:
```
λ ~/ /var/lib/slimserver/cache/InstalledPlugins/Plugins/Spotty/Bin/i386-linux/spotty
spotty v0.35.0
error: Required option 'name' missing
Usage: /var/lib/slimserver/cache/InstalledPlugins/Plugins/Spotty/Bin/i386-linux/spotty [options]

[... and so on; I'll omit the help message here]
```

**Expected behavior**
The `spotty` helper application is runnable and the Spotify plugin for slimserver can be used.

**Notify maintainers**

@phile314

**Metadata**

```
 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.118, NixOS, 21.03pre260232.733e537a8ad (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.03pre260232.733e537a8ad"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- pkgs.slimserver
# a list of nixos modules affected by the problem
module:
- services.slimserver
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109270
