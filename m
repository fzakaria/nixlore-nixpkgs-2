From: "HexF" <HexF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrading to Linux Kernel 5.10 destroys performance
Date: Mon, 19 Apr 2021 03:36:45 +0000
Message-ID: <119842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119842
X-GitHub-Login: HexF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

System performance is hurt when kernel 5.10 is used.

**To Reproduce**
Steps to reproduce the behavior:
1. Run some sort of performance benchmark (in my case, I launched Minecraft and loaded a world, and observed the average fps while running around)
2. Switch to kernel 5.10 and reboot.
3. Run this test again, and observe the average FPS drop (in my case from 60fps capped to ~10fps)

**Expected behavior**

Performance should remain consistent between the 2 kernel versions.

**Additional context**

Minecraft probably isn't the best data-driven test, I'd be happy to try other test between the versions.

I ran a whole bunch of `git bisect` and found that 285301cd1f3ec4521be8a9b816a99a095c34715c caused performance issues.

**Notify maintainers**

@mweinelt 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.108, NixOS, 21.05.20210331.efd9121 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(thobson): `"home-manager, nixpkgs-21.05pre273941.a2b0ea6865b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119842
