From: "natanlao" <natanlao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Yubikeys not detected by default in KeePassXC 2.6.3
Date: Tue, 20 Apr 2021 21:39:47 +0000
Message-ID: <119984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119984
X-GitHub-Login: natanlao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies in advance if this is the wrong place to file this -- if this isn't the right place, I'd appreciate a pointer.

**Describe the bug**

KeePassXC 2.6.3 will not detect hardware keys by default.

**To Reproduce**
Steps to reproduce the behavior:
1. Attempt to unlock a database with KeePass XC
2. Insert a hardware key
3. Press "Refresh" button next to "Hardware Key" field
4. No keys will be detected

**Expected behavior** KeePassXC detects hardware keys when inserted

**Screenshots** None

**Additional context** This problem is easily solved by adding a udev rule packaged by `yubikey-personalization`:

```
  services.udev.packages = with pkgs; [
    yubikey-personalization
  ];
```

I'm not sure how to implement this kind of fix in nixos.keepassxc, or if it should be fixed in the package or just documented somewhere.

**Notify maintainers** @turion @jonafato 

**Metadata**

```~> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.111, NixOS, 20.09.3869.7c23e16b656 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3869.7c23e16b656"`
 - channels(natan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: keepassxc
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119984
