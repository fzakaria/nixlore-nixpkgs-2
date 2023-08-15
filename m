From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: espanso-wayland: service start failure
Date: Tue, 15 Aug 2023 17:25:15 +0000
Message-ID: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

The service will not start properly. Resulting in Espanso not working. Running `journalctl --user -u espanso -e` I can see the following:

```console
Aug 15 10:14:09 rembot systemd[3238]: espanso.service: Scheduled restart job, restart counter is at 37388.
Aug 15 10:14:09 rembot systemd[3238]: Stopped espanso.
Aug 15 10:14:09 rembot systemd[3238]: Started espanso.
Aug 15 10:14:09 rembot .espanso-wrapped[1387420]: 10:14:09 [daemon(1387420)] [INFO] reading configs from: "/home/dust>
Aug 15 10:14:09 rembot .espanso-wrapped[1387420]: 10:14:09 [daemon(1387420)] [INFO] reading packages from: "/home/dus>
Aug 15 10:14:09 rembot .espanso-wrapped[1387420]: 10:14:09 [daemon(1387420)] [INFO] using runtime dir: "/home/dustin/>
Aug 15 10:14:09 rembot .espanso-wrapped[1387420]: 10:14:09 [daemon(1387420)] [INFO] system info: NixOS v23.11 - kerne>
Aug 15 10:14:09 rembot .espanso-wrapped[1387420]: 10:14:09 [daemon(1387420)] [WARN] keyboard layout watcher couldn't >
Aug 15 10:14:09 rembot .espanso-wrapped[1387420]: 10:14:09 [daemon(1387420)] [INFO] watching for changes in path: "/h>
Aug 15 10:14:09 rembot .espanso-wrapped[1387420]: 10:14:09 [daemon(1387420)] [INFO] espanso version: 2.1.8
Aug 15 10:14:09 rembot .espanso-wrapped[1387420]: 10:14:09 [daemon(1387420)] [INFO] spawning the worker process...
Aug 15 10:14:09 rembot .espanso-wrapped[1387420]: 10:14:09 [daemon(1387420)] [INFO] binded to IPC unix socket: /home/>
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [INFO] reading configs from: "/home/dust>
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [INFO] reading packages from: "/home/dus>
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [INFO] using runtime dir: "/home/dustin/>
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [INFO] system info: NixOS v23.11 - kerne>
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [INFO] binded to IPC unix socket: /home/>
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [INFO] using WaylandAppInfoProvider
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [WARN] EVDEV backend is being used, but >
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [WARN]   Although you CAN run espanso EV>
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [INFO] monitoring the status of the daem>
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [WARN]   to security reasons. Espanso su>
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [WARN]   area by only leveraging on the >
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [WARN]   /dev/input/* devices to detect >
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [WARN]   initial setup is completed.
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [WARN] unable to determine keyboard layo>
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [INFO] using EVDEVSource
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [ERROR] Unable to open EVDEV devices, th>
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [ERROR] You can either add the current u>
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [ERROR] thread 'engine thread' panicked >
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [ERROR] Unable to block the LinuxEventLo>
Aug 15 10:14:09 rembot .espanso-wrapped[1387426]: 10:14:09 [worker(1387426)] [ERROR] thread 'main' panicked at 'unabl>
Aug 15 10:14:09 rembot .espanso-wrapped[1387420]: 10:14:09 [daemon(1387420)] [ERROR] received unexpected exit code fr>
Aug 15 10:14:09 rembot .espanso-wrapped[1387413]: thread 'main' panicked at 'failed to launch daemon: unexpected erro>
Aug 15 10:14:09 rembot .espanso-wrapped[1387413]: note: run with `RUST_BACKTRACE=1` environment variable to display a>
Aug 15 10:14:09 rembot systemd[3238]: espanso.service: Main process exited, code=exited, status=101/n/a
Aug 15 10:14:09 rembot systemd[3238]: espanso.service: Failed with result 'exit-code'.
```

The Espanso

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `espanso-wayland` via `environment.systemPackages = with pkgs; [`
2. Enable the service with `services.espanso.enable = true;`
3. Reboot, or restart the service with `systemctl --user restart espanso`
4. Check the status of the service with `systemctl --user status espanso`
5. you will see something like:

```console
espanso.service - espanso
     Loaded: loaded (/home/dustin/.config/systemd/user/espanso.service; enabled; preset: enabled)
     Active: activating (auto-restart) (Result: exit-code) since Tue 2023-08-15 10:18:57 PDT; 611ms ago
    Process: 1391746 ExecStart=/nix/store/wnizz2x246m9vyqnlp1nmx77z80mniqm-espanso-2.1.8/bin/.espanso-wrapped launcher (code=exited, status=101)
   Main PID: 1391746 (code=exited, status=101)
        CPU: 148m
```

6. Check `journalctl` with `journalctl --user -u espanso -e` and you will see the above error.

### Expected behavior

- I expected the service to start successfully, and for Espanso to respond to particular keystrokes.

### Additional context

This is expected, but:

```console
λ espanso start
unable to start service: timed out
Hint: sometimes this happens because another Espanso process is left running for some reason.
      Please try running 'espanso restart' or manually killing all Espanso processes, then try again.
```

### Notify maintainers

@kimat
@theHedgehog0

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.44, NixOS, 23.11 (Tapir), 23.11.20230810.ce5e4a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```


Thank you.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249364
