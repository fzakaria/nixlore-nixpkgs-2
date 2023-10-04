From: "thomasdziedzic-calmwave" <thomasdziedzic-calmwave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to install vmware guest additions on aarch64
Date: Wed, 04 Oct 2023 11:33:20 +0000
Message-ID: <258983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258983
X-GitHub-Login: thomasdziedzic-calmwave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Let me start off by saying that I'm completely new to nixos (this is my first install that I did today) so there might be something obvious that I don't see yet.

I'm installing nixos in vmware fusion on macos and I'm trying to enable vmware guest additions in nixos. I enabled: `virtualisation.vmware.guest.enable = true;` and got an error say that it's unavailable on the hostPlatform "aarch64-unknown-linux-gnu".

### Steps To Reproduce
Steps to reproduce the behavior:
1. install nixos 23.05 (minimal) in vmware fusion on macos
2. try to enable vmware guest additions.
3. get error

### Expected behavior
It should configure nixos for vmware.

### Screenshots
![Screenshot 2023-10-04 at 6 22 02 AM](https://github.com/NixOS/nixpkgs/assets/112598295/d2f64dd8-66c7-40ec-9f5c-7c743809dec2)

### Additional context
I found https://github.com/NixOS/nixpkgs/issues/147650 which makes me think this should be supported.

I noticed that aarch64 isn't listed under https://search.nixos.org/packages?channel=23.05&show=xorg.xf86inputvmmouse&from=0&size=50&sort=relevance&type=packages

### Notify maintainers
There don't seem to be any maintainers for xf86-input-vmmouse

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[dev@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.4065.3b79cc4bcdc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(dev): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258983
