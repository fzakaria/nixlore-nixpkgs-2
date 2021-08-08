From: "il2020" <il2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Espanso doesn't run properly
Date: Sun, 08 Aug 2021 10:00:35 +0000
Message-ID: <133107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133107
X-GitHub-Login: il2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Sometimes the NixOS is not started (black screen), but in the journalctl I see many Espanso errors. Rebooting the system helps.

### Steps To Reproduce
1. Add to /etc/nixos/configuration.nix `environment.systemPackages = with pkgs; [ espanso libnotify xclip ];`
2. `nixos-rebuild switch` and run espanso.
3. Use NixOS every day (boot and shutdown).

### Expected behavior
Espanso starts without errors.

### Additional context
I've tried to correct the problem by changing `~/.config/systemd/user/espanso.service`. And now it looks like this:
```ini
[Unit]
Description=espanso daemon

[Service]
Type=simple
ExecStart=/run/current-system/sw/bin/espanso daemon
Restart=on-failure
RestartSec=10

[Install]
WantedBy=default.target
```
journalctl:
```text
авг 08 12:19:17 mi systemd[1489]: espanso.service: Scheduled restart job, restart counter is at 19.
авг 08 12:19:17 mi systemd[1489]: Stopped espanso daemon.
авг 08 12:19:17 mi systemd[1489]: Started espanso daemon.
авг 08 12:19:17 mi espanso[1587]: Error: 'notify-send' command is needed for espanso to work correctly, please install it.
авг 08 12:19:17 mi espanso[1587]: Error: 'xclip' command is needed for espanso to work correctly, please install it.
авг 08 12:19:17 mi espanso[1587]: Pre-check was not successful, espanso could not be started.
авг 08 12:19:17 mi systemd[1489]: espanso.service: Main process exited, code=exited, status=5/NOTINSTALLED
авг 08 12:19:17 mi systemd[1489]: espanso.service: Failed with result 'exit-code'.
авг 08 12:19:27 mi systemd[1489]: espanso.service: Scheduled restart job, restart counter is at 20.
авг 08 12:19:27 mi systemd[1489]: Stopped espanso daemon.
авг 08 12:19:27 mi systemd[1489]: Started espanso daemon.
авг 08 12:19:27 mi espanso[1590]: Error: 'notify-send' command is needed for espanso to work correctly, please install it.
авг 08 12:19:27 mi espanso[1590]: Error: 'xclip' command is needed for espanso to work correctly, please install it.
авг 08 12:19:27 mi espanso[1590]: Pre-check was not successful, espanso could not be started.
авг 08 12:19:27 mi systemd[1489]: espanso.service: Main process exited, code=exited, status=5/NOTINSTALLED
авг 08 12:19:27 mi systemd[1489]: espanso.service: Failed with result 'exit-code'.
авг 08 12:19:37 mi systemd[1489]: espanso.service: Scheduled restart job, restart counter is at 21.
авг 08 12:19:37 mi systemd[1489]: Stopped espanso daemon.
авг 08 12:19:37 mi systemd[1489]: Started espanso daemon.
авг 08 12:19:37 mi espanso[1593]: Error: 'notify-send' command is needed for espanso to work correctly, please install it.
авг 08 12:19:37 mi espanso[1593]: Error: 'xclip' command is needed for espanso to work correctly, please install it.
авг 08 12:19:37 mi espanso[1593]: Pre-check was not successful, espanso could not be started.
авг 08 12:19:37 mi systemd[1489]: espanso.service: Main process exited, code=exited, status=5/NOTINSTALLED
авг 08 12:19:37 mi systemd[1489]: espanso.service: Failed with result 'exit-code'.
авг 08 12:19:48 mi systemd[1489]: espanso.service: Scheduled restart job, restart counter is at 22.
авг 08 12:19:48 mi systemd[1489]: Stopped espanso daemon.
авг 08 12:19:48 mi systemd[1489]: Started espanso daemon.
авг 08 12:19:48 mi espanso[1596]: Error: 'notify-send' command is needed for espanso to work correctly, please install it.
авг 08 12:19:48 mi espanso[1596]: Error: 'xclip' command is needed for espanso to work correctly, please install it.
авг 08 12:19:48 mi espanso[1596]: Pre-check was not successful, espanso could not be started.
авг 08 12:19:48 mi systemd[1489]: espanso.service: Main process exited, code=exited, status=5/NOTINSTALLED
авг 08 12:19:48 mi systemd[1489]: espanso.service: Failed with result 'exit-code'.
```

### Notify maintainers
@kimat

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/wzach25vwapl3sa6f7gylqank3jhhsin-bash-interactive-4.4-p23-dev
copying path '/nix/store/wzach25vwapl3sa6f7gylqank3jhhsin-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.2075.ff1ea3a36c1 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(il): `""`
 - channels(root): `"nixos-21.05.2132.733682c3292"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133107
