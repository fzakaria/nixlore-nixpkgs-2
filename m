From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE applications over-scaled on HiDPI display
Date: Sun, 23 Aug 2020 05:43:02 +0000
Message-ID: <96055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96055
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Some KDE applications like Dolphin and Konsole get GUI over-scaled on current master. But they works fine before #84232 .

**To Reproduce**
Steps to reproduce the behavior:
1. Checkout current master(`5be356a9`)
1.  Use this configuration to `build-vm`:
```nix
{
  users.users.root.initialPassword = "";
  services.xserver = {
    enable = true;
    dpi = 144;
    desktopManager.plasma5.enable = true;
    displayManager.sddm.enable = true;
  };
}
```
2. Run the VM and check Dolphin GUI.
3. Checkout `de1c8a03^` (the parent of the merge commit of staging branch, actually `eac5ef8a`) and repeat steps above.

**Expected behavior**
Font size, icon size and menu height should be smaller and be the same as previous.

**Screenshots**
Note that for comparison, "System Settings" has correct GUI scale in both screenshots, but "Dolphin" does not.
Title bar always has correct font size.

Current master: (Dolphin GUI is too large)
https://user-images.githubusercontent.com/14816024/90971416-92b29200-e542-11ea-8dbf-b22cf9acb280.png

Expected: (Previous. Tested on `eac5ef8aa9c0ddd948b20e83d9d7b37cd0132a81`)
https://user-images.githubusercontent.com/14816024/90971417-96461900-e542-11ea-93a4-add3b4c68e76.png

**Additional context**
In KDE "Display Configuration", "Global scale" is always set to `1.0`. Only xserver dpi is set.

**Notify maintainers**

@petabyteboy
cc @worldofpeace @ttuegel

**Metadata**
> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.59, NixOS, 20.09pre239318.c59ea8b8a0e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre239318.c59ea8b8a0e"`
 - channels(oxa): `"home-manager, mozilla"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.xserver.desktopManager.plasma5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96055
