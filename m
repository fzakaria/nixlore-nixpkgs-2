From: "lunacd" <lunacd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iBus does not work in Firefox on 22.05
Date: Wed, 01 Jun 2022 18:49:18 +0000
Message-ID: <175802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175802
X-GitHub-Login: lunacd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
iBus does not work in Firefox on 22.05. Works fine for all other applications.

### Steps To Reproduce
Steps to reproduce the behavior:
Install firefox and iBus. Try to use iBus in firefox and nautilus (and everything else).

### Expected behavior
iBus works in everything.

### Screenshots

https://user-images.githubusercontent.com/35328328/171479391-42abfd4f-3d66-4797-87d5-6008b3169ec4.mp4

### Additional context
Relevant parts of `configuration.nix`.
```
{
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.inputMethod = {
    enabled = "ibus";
    ibus.engines = with pkgs.ibus-engines; [ libpinyin ];
  };

  fonts.fonts = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
  ];

  environment.systemPackages = with pkgs; [
    firefox
  ];

  system.stateVersion = "22.05";
}
```
Might be related: https://github.com/NixOS/nixpkgs/issues/37853

### Notify maintainers

I'm not sure where to problem lies so I'm pinging maintainers for both firefox and iBus.

@ttuegel @sowelisuwi @ericsagnes @lovesegfault @mweinelt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05.262.2a64cd672b2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(haowenl): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175802
