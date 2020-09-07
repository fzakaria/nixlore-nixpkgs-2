From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "/dev/fd/62: No such file or directory" in init script on nixos-unstable(-small)
Date: Mon, 07 Sep 2020 18:16:07 +0000
Message-ID: <97383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97383
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It's easiest to see in this picture:
![image](https://user-images.githubusercontent.com/28582702/93910997-afafc180-fcb6-11ea-9436-b52206098f96.png)

**To Reproduce**
Steps to reproduce the behavior:
1. Rebuild system with nixpkgs at 0a64ff8152b46d691a0a087598a489c49752d142
2. Reboot
3. Notice how init complains about /dev/fd/62

**Expected behavior**
No error pertaining to /dev/fd/62.

**Screenshots**
See above.

**Additional context**
I don't actually remember when this started, because the boot logging scrolls so fast I missed it a few times (and I might have updated nixos-unstable-small at some point). The problematic line is: https://github.com/NixOS/nixpkgs/blob/64dd9c1d6a6a7a9a89806b0e87d536483ba0a4f3/nixos/modules/system/boot/stage-2-init.sh#L117

According to the blame, that hasn't been touched in 5 years, so I don't know why this would start cropping up now.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.9-zen1, NixOS, 20.09.20200906.bcce737-cosmere (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20200903_8a945d6`
 - channels(root): `""`
 - nixpkgs: `/home/vin/.config/nixpkgs/compat`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: system
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97383
