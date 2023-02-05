From: "exzombie" <exzombie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd 250.9 causes loopback to lose addresses when resuming from suspend
Date: Sun, 05 Feb 2023 15:07:16 +0000
Message-ID: <214767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214767
X-GitHub-Login: exzombie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After upgrading two machines running NixOS 22.05 from nixpkgs 5d7d1d5f742e6bb57dd2e3d7b433fb4010c7af22 to 0874168639713f547c05947c76124f78441ea46c, suspend breaks networking by removing addresses from the `lo` interface. Yeah, no more `127.0.0.1` and `::1`, which causes all sorts of problems.

Commit 79decf8ea0dc9ff6e077e6fb3032302a2e0a1882 appears to be the culprit.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `ip a show dev lo` and confirm that it has both `127.0.0.1` and `::1` addresses.
2. Suspend and resume.
3. Run `ip a show dev lo`; no addresses are present

### Expected behavior
The output of `ip a show dev lo` should be identical before and after suspend.

### Additional context
I noticed that, in the new generation, the log of `systemd-networkd.service` shows
```
lo: Unmanaging interface
```
where no such entries are logged in the old (i.e. working) generation. Based on this, I tested commit 79decf8ea0dc9ff6e077e6fb3032302a2e0a1882 and its parent. Indeed, the commit that introduced systemd 250.9 exhibits the problematic behaviour, whereas its parent with systemd 250.8 does not. Checking out 0874168639713f547c05947c76124f78441ea46c (which is the current version of nixos-22.05) and reverting 79decf8ea0dc9ff6e077e6fb3032302a2e0a1882 on top also fixes the problem.


### Notify maintainers
@flokli @kloenk @mic92

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-21.11.336020.2128d0aa28e, nixos-hardware, nixos-unstable-22.05pre335103.6daa4a5c045"`
 - channels(exzombie): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214767
