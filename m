From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon not appear in the lightdm's login session list
Date: Mon, 24 Jan 2022 08:29:28 +0000
Message-ID: <156456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156456
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
A clear and concise description of what the bug is.
After enabled the `pantheon` with
```
xserver = {
      enable = true;
      displayManager = {
        lightdm={
          enable = true;
        };
        defaultSession = "plasma";
      };

      desktopManager = {
        plasma5 = { enable = true; };
        xfce={enable = true;};
        pantheon = {enable = true;}; # <---THIS LINE!
      };
    };
```
and reboot the computer, I failed to choose the pantheon session in the `lightdm`'s login screen.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `pantheon` as above.
2. `sudo nixos-rebuild boot`
3. reboot the computer
4. Try to choose `pantheon` in the `lightdm` greeter screen.
5. Only `xfce` and `plasma` (X11 and wayland) are available, and `pantheon` is absent.
### Expected behavior
A clear and concise description of what you expected to happen.

The `pantheon` sesson should be available in the session select combo box.

### Screenshots
If applicable, add screenshots to help explain your problem.
![screen](https://user-images.githubusercontent.com/2651231/150750038-de917061-690d-4292-805e-03c2585f1f17.jpg)
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev
copying path '/nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre347947.689b76bcf36"`
 - channels(astrojhgu): `"android, nixos-21.11pre329341.9e70e9f732f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156456
