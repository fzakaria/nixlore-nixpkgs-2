From: "a-sebi" <a-sebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teams-for-linux: JavaScript TypeError "properties of undefined (reading 'play')"
Date: Thu, 09 Feb 2023 23:24:48 +0000
Message-ID: <215593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215593
X-GitHub-Login: a-sebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Audio notifications in `teams-for-linux` do not play and a pop-up appears with a JavaScript error. The error raised is quoted below:
```
Uncaught Exception:
TypeError: Cannot read properties of undefined (reading 'play')
```
A screenshot of the error is also provided which references the `nix` store path pointing to `index.js`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start `teams-for-linux`.
2. Get a notification from either a direct message, or the start of a meeting.
3. Popup with error appears.

### Expected behavior
Notifications play an audio tone and do not create a Javascript error.

### Screenshots
If applicable, add screenshots to help explain your problem.
![image](https://user-images.githubusercontent.com/9432990/217955101-b43c12c2-5762-4951-adae-f860539f7be6.png)

### Additional context
- NixOS configuration using flakes.
- `teams-for-linux` version is 1.0.45.
- Other notifications in my system work fine such as Slack and Firefox.
- Running Hyprland, Gnome is also installed. Issue is not dependent on desktop environment as it occurs in both Gnome and Hyprland.
- Using `pipewire` for audio. Config below:
```
  hardware.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    config.pipewire = {
      "context.properties" = {
      "link.max-buffers" = 16; # version < 3 clients can't handle more than this
      "log.level" = 2; # https://docs.pipewire.org/page_daemon.html
      };
    };
  };
```
### Notify maintainers
@muscaln

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.9, NixOS, 23.05 (Stoat), 23.05.20230202.a100acd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/n14283gcxp1l2qj0h53lngw4rl4y9xkd-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215593
