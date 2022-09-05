From: "cizra" <cizra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Flatpak apps can't launch the default browser
Date: Mon, 05 Sep 2022 12:39:58 +0000
Message-ID: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851
X-GitHub-Login: cizra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Flatpak apps (like Thunderbird) can't launch the default browser

### Steps To Reproduce
Steps to reproduce the behavior:
1. `flatpak --user install org.mozilla.Thunderbird`
3. Verify you have a default browser: `xdg-settings get default-web-browser` - I'm getting `firefox.desktop` as output
4. Open Thunderbird. Click on any link in a mail or somewhere in UI (there's the "Donate" link on one of the tabs shown by Thunderbird on a clean install)

### Expected behavior
Default browser opens.

### Screenshots
![image](https://user-images.githubusercontent.com/2131991/188449978-dcbae4ac-47d5-4a67-9fa5-6127d0a7571c.png)

### Additional context
```
  programs.sway.enable = true;
  services.flatpak.enable = true;
  xdg.portal = {
    wlr.enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    enable = true;
  };
```
To make sure my user settings aren't messed up, I created a new `test` user in my system. It too exhibited the buggy behavior.

### Notify maintainers
@jtojnar 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.126, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.337975.eabc3821918, unstable-22.11pre405560.2da64a81275"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189851
