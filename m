From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [android-studio] Consider removing version string from desktop name.
Date: Thu, 24 Feb 2022 05:39:35 +0000
Message-ID: <161621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161621
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm using NixOS "/ on tmpfs" mode, so I persist my dconf by using a module of home-manager.
When I persist the state of GNOME app drawer, I need to write down desktop file name to .nix config.

But currently, Android Studio's desktop contains a string of version, this because `desktopItem` contains `drvName`.
Details: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/editors/android-studio/common.nix#L162

I also notice `drvName` used in icon too, which will cause icon file contains version string,
I think we can remove them too. If maintainer agrees, I will make a PR to deal with this.

### Notify maintainers

@fabianhjr 

Also, I noticed another maintainer deleted the account: https://github.com/NixOS/nixpkgs/pull/93558
Maybe I can send him / her an E-mail for asking what happened, and drop the maintainer info.

### Metadata

```console
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.24-xanmod1-tt, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(root): `"nixos"`
 - channels(vanilla): `""`
 - nixpkgs: `/nix/store/d9wpzgyjlpw1424kw2lyilah6690fnk3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161621
