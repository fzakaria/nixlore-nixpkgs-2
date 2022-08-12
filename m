From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: iwd needs restart after suspending
Date: Fri, 12 Aug 2022 12:04:01 +0000
Message-ID: <186274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186274
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On my Lenovo Thinkpad X1 Carbon Gen 9 I observe that after suspending, WLAN connectivity is gone. `systemctl restart iwd` helps.

I had this before release-22.05, it got fixed with release-22.05 with iwd-1.27, but came back setting `boot.kernelPackages = pkgs.linuxPackages_latest` and thus upgrading from 5.15 to 5.19. 

It also happens with 5.17 and 5.18, so the breaking change was somewhere in between 5.15 and 5.17.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use
```
  networking.wireless.iwd.enable = true; #iwd
  networking.wireless.iwd.settings = {
    General = { EnableNetworkConfiguration = true; };
  };
  networking.wireless.enable = false;  # Enables wireless support via wpa_supplicant.
  networking.dhcpcd.enable = false;
  networking.useNetworkd = true;
  networking.useDHCP = false;
```
3. Connect to WLAN
4. Supsend (`systemctl suspend`)
5. Wake up
6. Notice that WLAN is gone, and `iwctl station list` shows no devices
7. Run `systemctl restart iwd`
8. WLAN comes back, iwctl station list` shows `wlan0`.

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
After step 5, WLAN should be up

### Additional context

I will try to take this upstream, I am opening this mostly as a place of reference in case others have a similar problem.

### Notify maintainers
@mic92 @dtzWill

### Metadata

```console
~ $ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.59, NixOS, 22.05 (Quokka), 22.05.2320.3c8a5fa9a69`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(jojo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186274
