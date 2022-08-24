From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openbox does not work together with KDE
Date: Wed, 24 Aug 2022 17:45:35 +0000
Message-ID: <188204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188204
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Openbox supports sessions with both KDE and Openbox. However, enabling both does not work. There is no session that combines them both: http://openbox.org/wiki/Help:Using_Openbox_in_KDE

### Steps To Reproduce
Steps to reproduce the behavior:
```nix
desktopManager.plasma5.enable = true;
desktopManager.plasma5.supportDDC = true;
displayManager.gdm.enable = true;
windowManager.openbox.enable = true;
```
### Expected behavior
Gdm provides a session name "KDE/Openbox" or similar.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The system does contain a binary/script called `openbox-kde-session` as mentioned in the wiki post.
 I tried to add a custom session but that did not work. It did not get listed in Gdm:
```nix
services.xserver = {
    desktopManager.plasma5.enable = true;
        desktopManager.plasma5.supportDDC = true;
        displayManager.gdm.enable = true;
        displayManager.session = [
          {
            manage = "desktop";
            name = "KDE/Openbox";
            start = ''
              ${pkgs.openbox}/bin/openbox-kde-session &
              waitPID=$!
            '';
          }
        ];
};
```
### Notify maintainers

plasma5: @K900
gdm: @jtojnar (last contributor that was fairly active)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/51zlypw5hnf1b9lg56vlgfwla5zq1s9w-bash-interactive-5.1-p16-dev
copying path '/nix/store/51zlypw5hnf1b9lg56vlgfwla5zq1s9w-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60, NixOS, 22.05 (Quokka), 22.05.20220821.23534df`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(me): `"nixos-21.05.4470.3b422991781, nixos-unstable-21.11pre323695.9aeeb7574fb"`
 - channels(root): `"nixos-21.11.334587.e6377ff3554, nixos-unstable-22.05pre338911.03ec468b140"`
 - nixpkgs: `/nix/store/mrf1rcmvfwsgdcrcvgg06mfz12im6inf-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188204
