From: "dklementowski" <dklementowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teams-for-linux segfault when trying to share screen on Wayland
Date: Sat, 28 Jan 2023 02:18:19 +0000
Message-ID: <213058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213058
X-GitHub-Login: dklementowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The application source is here: https://github.com/IsmaelMartinez/teams-for-linux
I don't think the problem is in upstream as the Flatpak version works fine and that's what I use for now. 
The application works, I can join a call, but it crashes when trying to share a screen. Maybe there's something missing, like access to xdg-desktop-portal? 

In the Terminal it throws:

```
[nix-shell:~]$ teams-for-linux 
[9054:0128/025903.862990:ERROR:gpu_init.cc(523)] Passthrough is not supported, GL is egl, ANGLE is 
Segmentation fault (zrzut pamięci)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run the application on Wayland
2. Try to share a screen
3. Expect crash

### Expected behavior
It should allow to share screen with PipeWire through xdg-desktop-portal.

### Additional context
I use Plasma on Wayland on AMD graphics. I don't experience issues with screen sharing in other apps like Slack or Firefox (installed from nixpkgs).
Let me know if I can help somehow with testing and what not.

### Notify maintainers
@muscaln 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.8, NixOS, 23.05 (Stoat), 23.05.20230127.14b6cf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - channels(dominik): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213058
