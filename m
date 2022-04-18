From: "hyphenrf" <hyphenrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME 42: gnome-online-accounts fails to load any webkit view after upgrade
Date: Mon, 18 Apr 2022 13:39:24 +0000
Message-ID: <169201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169201
X-GitHub-Login: hyphenrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
goa will expire google account access tokens and not allow me to re-login after upgrading to 42.
I've tried clearing everything goa-related from config and cache user dirs, to no avail. It keeps loading infinitely.
Running `gnome-control-center online-accounts` from the commandline and then picking the google account outputs this `error: bwrap: Can't mkdir parents for /run/current-system/sw/share/fonts: No such file or directory`

### Steps To Reproduce
Steps to reproduce the behavior:
1. login to google via goa on 21.11
2. change channel from 21.11 to unstable
3. rebuild --upgrade

### Screenshots
This is how it looks now when I click on google:

![empty webkit view loading infinitely](https://files.catbox.moe/rp3s2c.png)

### Additional context
gnome-shell is running on wayland by default
Since this seems to be touching fonts, here's my fonts config
```nix
{
  # ...
  fonts = {
    fonts = with pkgs; [ jetbrains-mono ];
    fontconfig.defaultFonts = {
      monospace = [ "JetBrains Mono" ];
    };
  };
  #...
}
```

### Notify maintainers
@bobby285271
@hedning
@jtojnar
@dasj19
@maxeaubrey

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre369756.75ad56bdc92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169201
