From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libmtp 1.1.19 upgrade breaks GVFS mounting (MTP, Android Devices, etc)
Date: Sat, 13 Nov 2021 23:45:24 +0000
Message-ID: <145824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145824
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When setting `services.gvfs.enable = true;` in a NixOS system based on https://github.com/NixOS/nixpkgs/pull/144290, mounting Android phones via MTP stops working, as GVFS crashes continually.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Ensure your system is being built from 7b0696106d5ab653284d17cd7a070e40e3f3f3cf of Nixpkgs
2. Set `services.gvfs.enable = true;` in your NixOS config
3. Try to mount any android device via MTP, and observe that GVFS in fact crashes outright, even though MTP is only one of its features.

### Expected behavior
Being able to use GVFS in any capacity.

### Additional context
This breakage happens in any context, regardless of desktop environment. The upstream developer seems confused about the cause of this bug, and as far as I have read is blaming KDE/OpenSuse for the breakage.

https://github.com/libmtp/libmtp/issues/84

### Notify maintainers

@lovesegfault

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[pasha@newtoncrosby:~]$ nixos-version --revision
7b0696106d5ab653284d17cd7a070e40e3f3f3cf

[pasha@newtoncrosby:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.15, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(root): `"nixos-21.11pre327669.b67e752c29f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145824
