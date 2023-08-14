From: "rypervenche" <rypervenche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Locales (LC_MESSAGES) aren't working for certain packages
Date: Mon, 14 Aug 2023 02:27:02 +0000
Message-ID: <249010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249010
X-GitHub-Login: rypervenche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the Finnish locale, certain packages seem to not respect the LC_MESSAGES for that language. I haven't tested many other locales yet or a lot of different packages, but I did notice a few that this seems to be the case with. I'm also not sure if this is an issue with how some packages were built or with something in the NixOS environment. These translations work on my Gentoo machines with the same package versions. I'm also very new to NixOS, so please forgive me if I've missed anything important.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set locale to Finnish in configuration.nix: `i18n.defaultLocale = "fi_FI.UTF-8";`
2. As a non-root user type `su -`. Instead of saying "Salasana: ", it says "Password: ". I've tested this with "fr_FR.UTF-8" as well and verified that the source code does indeed have translations for these two languages.
3. A GUI package that I also noticed this with is `blueman-applet` from the `blueman` package. The tray menu should be completely translated, but is completely in English for me.

### Expected behavior
Text should be translated into the locale that I am using.

### Additional context
I can see that the LC_MESSAGES files for these two programs exist and contain the translations in the .mo files.
```
rypervenche@jodi:/nix/store$ fd blueman | rg 'fi/LC_MESSAGES'
zfmrng2pwdxqzs3cx5vi9qwcyy25i3zy-blueman-2.3.5/share/locale/fi/LC_MESSAGES/blueman.mo
lwmgh1f947ammhmslmys3qxx1qm11yd9-blueman-2.3.5/share/locale/fi/LC_MESSAGES/blueman.mo

rypervenche@jodi:/nix/store$ fd util-linux | rg 'fi/LC_MESSAGES'
v54ban0gh2iv2giy9kbl7mkckp56mldy-util-linux-2.39-lib/share/locale/fi/LC_MESSAGES/util-linux.mo
c67kb57rfi56aibv5xdb34wgbndb6sdl-util-linux-2.38.1-lib/share/locale/fi/LC_MESSAGES/util-linux.mo
```

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.45, NixOS, 23.05 (Stoat), 23.05.2753.3fe694c4156b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249010
