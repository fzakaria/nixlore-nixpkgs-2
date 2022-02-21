From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.gnome.gnome-keyring.enable = true; needs dconf as well
Date: Mon, 21 Feb 2022 12:38:41 +0000
Message-ID: <161224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161224
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When enabling `servicse.gnome.gnome-keyring`, but not `programs.dconf`. The keyring will generally not work, but without very conclusive errors. Symptoms include:

* Operations involving the keyring (like unlocking your GPG key) block for 30s-1min before continuing
* No keyring shows up in `gnome.seahorse`, just SSH/GPG keys
* Applications using `libsecret` aren't able to store any secrets

### Steps To Reproduce

Put
```nix
  services.gnome.gnome-keyring.enable = true;
  programs.dconf.enable = false;
```
into your `configuration.nix`.

### Expected behavior

The `gnome-keyring` NixOS module should enable dconf if it depends on it.

### Notify maintainers

cc @NixOS/gnome

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161224
