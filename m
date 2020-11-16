From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spice-client-glib-usb-helper: Error setting facl: Operation not permitted
Date: Mon, 16 Nov 2020 18:45:28 +0000
Message-ID: <103981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103981
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After merging: https://github.com/NixOS/nixpkgs/pull/97826 spice usb redirection in virt-viewer still yields: `spice-client-glib-usb-helper: Error setting facl: Operation not permitted`

**To Reproduce**
Steps to reproduce the behavior:
1. set: `virtualisation.spiceUSBRedirection.enable = true`
2. Start virt-viewer from command line and attach to vm
3. Redirect a usb device to vm

**Expected behavior**
USB device should be redirected to VM.

**Additional context**
According to the documentation [here](https://github.com/NixOS/nixpkgs/blob/002a5f9de16130ac9f8e474de75d9b5eca7bf4bd/nixos/modules/virtualisation/spice-usb-redirection.nix#L7), `spice-client-glib-usb-acl-helper` should be installed with setuid permissions. But on my system it is not. `sudo chmod u+s $(which spice-client-glib-usb-acl-helper)` is a workaround for the issue.

Do we maybe need a `setuid = true;` around [here](https://github.com/NixOS/nixpkgs/blob/002a5f9de16130ac9f8e474de75d9b5eca7bf4bd/nixos/modules/virtualisation/spice-usb-redirection.nix#L19) ?

**Notify maintainers**
* @lheckemann 


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 21.03pre252083.2deeb58f494 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"home-manager, nixos-21.03pre252083.2deeb58f494, nixos-hardware"`
 - channels(ente): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - virtualisation.spiceUSBRedirection
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103981
