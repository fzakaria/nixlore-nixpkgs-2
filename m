From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-tmpfiles deletes Xauthority files in /run/lightdm
Date: Wed, 17 Mar 2021 14:19:35 +0000
Message-ID: <116631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116631
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

This is the exact same bug as reported over on arch: https://bugs.archlinux.org/task/57046.

In a nutshell, systemd-tmpfiles will delete the `xauthority` file in `/run/lightdm/${USER}` periodically if `services.displayManager.lightdm.extraConfig = "user-authority-in-system-dir = true"`, resulting in all kinds of fun behavior from running WMs/DEs.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `services.displayManager.lightdm.extraConfig = "user-authority-in-system-dir = true"`
2. Log into lightdm and wait a bit (or run `sudo systemctl start systemd-tmpfiles-clean`)
3. Observe how you're unable to launch X applications

**Expected behavior**

X applications should continue to work normally, even with this option set.

**Additional context**

While the "fix" is quite obvious (Just make the `0` in [lightdm.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/lightdm.nix#L315) a `-`), I'm not sure this is correct. Why is this 0 in the first place? Clearly the arch maintainer also made the same "mistake". Is this recommended by upstream?

canonical/lightdm#143 also references this issue, where it is suggested that maybe the directory should be moved, so I'm not convinced just changing that is correct.

**Notify maintainers**

@worldofpeace 

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.22, NixOS, 20.09.20210311.6be212c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210308_1c0e3e4`
 - channels(root): `"nixos-20.09.2750.85abeab48b5, nixos-hardware"`
 - channels(tlater): `"nixpkgs-21.05pre272788.870dbb751f4"`
 - nixpkgs: `/home/tlater/.nix-defexpr/channels/nixpkgs`

Note: the channels are wrong and only reflect my current `nix-shell` (should really clean out my channels), see my [flake.lock](https://github.com/TLATER/nixos-hosts/blob/master/flake.lock).

Maintainer information:

```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116631
