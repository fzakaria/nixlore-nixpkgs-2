From: "qhga" <qhga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qutebrowser-qt6 does not follow system cursor theme
Date: Mon, 05 Dec 2022 22:15:54 +0000
Message-ID: <204693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204693
X-GitHub-Login: qhga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Similar to the issue mentioned in #181176, when qutebrowser with qt6 is installed it does not follow the system cursor theme.
It appears as if all qt6 applications share this problem right now.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install qutebrowser-qt6 package.
2. Set a default cursor in your nix config / homemanager config
3. Open up qutebrowser and move the mouse over the window => Should show the default X Mouse theme instead of the custom one.
4. The screenshot below should help to understand the problem

### Expected behavior
qt6 apps should also adhere to the cursor theme.

### Screenshots
![image](https://user-images.githubusercontent.com/15987853/205752617-c61fbf04-f498-4d9f-801e-c2cdb56d1bd5.png)

### Additional context
With the regular qutebrowser package the cursor theme works fine.

Relevant package source: https://github.com/NixOS/nixpkgs/blob/61a8a98e6d557e6dd7ed0cdb54c3a3e3bbc5e25c/pkgs/applications/networking/browsers/qutebrowser/default.nix#L153

I am using bspwm + lightdm.

Relevant homemanager config snippet:
```
home = {
    # ...
    pointerCursor = {
      x11.enable = true;
      name = "Bibata-Original-Amber";
      package = pkgs.bibata-cursors;
      size = 16;
    };
};
```

Relevant nix config snippet:
```
services = {
    # ...
    xserver = {
          # ...
          gtk.cursorTheme = {
            name = "Bibata-Original-Amber";
            package = pkgs.bibata-cursors;
            size = 16;
          };
   };
}
```

### Notify maintainers
@jagajaga @rnhmjoj @ebzzry @dotlambda @nrdxp

Thanks for your work! This is not urgent and I just wanted to leave it here for others with similar problems.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.9, NixOS, 23.05 (Stoat), 23.05.20221125.5dc7114`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204693
