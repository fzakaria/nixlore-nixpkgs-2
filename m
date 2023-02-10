From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: octave: editor default color scheme has terrible contrast if system is using dark mode
Date: Fri, 10 Feb 2023 23:04:54 +0000
Message-ID: <215747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215747
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The default color scheme of the editor of GNU Octave's GUI, for some reason, depends on whether the system is using light or dark mode.
If the system is using light mode, then the default color scheme will be correct: either white background with dark text, or dark background with light text.
If, however, the system is using dark mode, then some elements of the default color scheme will be switched, but not others: that means you'll get a white background with light text, or a dark background with dark text.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Put your desktop environment in dark mode (I used KDE Plasma (both X11 and Wayland) with Breeze Dark)
2. Open Octave's GUI (needs `octaveFull` package, launch with `octave --gui`)
3. If it's not the first time opening the program, reload the default style:
  - In the top bar, Edit > Preferences
  - Click on Editor, scroll down to the almost bottom, and click "Reload default styles"
  - Apply
4. In the main window, go to the Editor
5. When writing text, you'll see that it's dark with a dark background.
  - If you checked "Second color mode (light/dark)" (and "Reload default styles") in the settings, then it's light with a white background.

### Expected behavior
The system theme should either change the color style completely or not at all, instead of changing it partially and creating a poor contrast. 

### Screenshots

(Look on the right side of the image)

With system dark mode:

![image](https://user-images.githubusercontent.com/40663462/218216980-ae6b7c99-9af6-484e-89fb-c286ba4310b5.png)
![image](https://user-images.githubusercontent.com/40663462/218217462-0b73b549-9498-44f8-b269-959f73b7e18a.png)

With system light mode (correct):

![image](https://user-images.githubusercontent.com/40663462/218218010-7951cd8a-b833-4f97-996a-4844a1f142f6.png)
![image](https://user-images.githubusercontent.com/40663462/218218223-607721ac-8cbd-4f65-bec4-5c6bab47f022.png)


### Additional context
This only affects loading the default color scheme: when already applied, changing the system theme changes nothing in Octave.
A workaround to this issue is thus setting the system theme to light, applying the desired color scheme in Octave, and then switching back to the system dark theme.

I don't know if this bug is a NixOS exclusive, or if it's also upstream.

### Notify maintainers
@doronbehar

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8-zen1, NixOS, 23.05 (Stoat), 23.05.20230201.79feedf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215747
