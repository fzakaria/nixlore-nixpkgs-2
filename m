From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Heroic white screens seconds after launch
Date: Thu, 07 Sep 2023 17:41:39 +0000
Message-ID: <253887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253887
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Upon launching, [`heroic`](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/games/heroic/default.nix) white screens without any visible errors.

### Steps To Reproduce
1. Install `heroic` or `heroic-unwrapped`
2. Run the app
3. See white screen

### Expected behavior
It works without white screening

### Additional context
- Since `heroic` runs fine when using its pre-built AppImage, I don't suspect that there is any issue with my hardware, drivers, or software.
- After testing, I have found out that the issue exists on `i3` specifically. It works fine on KDE. (Note: I haven't tried on similar environments like Sway)
- Running `stalonetray` produces the following output upon exiting `heroic`:
    ```
    X11 error: BadWindow (invalid Window parameter) (request: X_ConfigureWindow, resource 0xc)
    X11 error: BadWindow (invalid Window parameter) (request: X_MapWindow, resource 0x8)
    X11 error: BadWindow (invalid Window parameter) (request: X_GetWindowAttributes, resource 0x3)
    X11 error 3 detected at debug.c:156:print_icon_data
    X11 error: BadWindow (invalid Window parameter) (request: X_ChangeWindowAttributes, resource 0x2)
    X11 error: BadWindow (invalid Window parameter) (request: X_UnmapWindow, resource 0xa)
    X11 error: BadWindow (invalid Window parameter) (request: X_ReparentWindow, resource 0x7)
    X11 error: BadWindow (invalid Window parameter) (request: X_ConfigureWindow, resource 0xc)
    X11 error: BadWindow (invalid Window parameter) (request: X_MapWindow, resource 0x8)
    X11 error 3 detected at xutils.c:115:x11_get_server_timestamp
    X11 error: BadWindow (invalid Window parameter) (request: X_SendEvent, resource 0x19)
    X11 error 3 detected at xutils.c:260:x11_get_window_size
    ```

### Notify maintainers

Hello, @aidalgol 👋🏻 

### Metadata
```console
[getpsyched@potato:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.49, NixOS, 23.11 (Tapir), 23.11.20230830.e7f38be`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/jfji1id0l3xxy8mgph757dwyngsjaamr-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253887
