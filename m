From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Tue, 28 Nov 2023 22:23:40 +0000
Message-ID: <249364.c1830854312@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-1830854312
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, what I meant by "broken" is that the software itself does not work in its current state. 

I had a look for the service file, and they seem to have:

```
λ cat -p /home/dustin/.config/systemd/user/default.target.wants/espanso.service

[Unit]
Description=espanso

[Service]
ExecStart=/nix/store/kflc5d4nli6kmyllrdjmn7900ib1jsfq-espanso-2.1.8/bin/.espanso-wrapped launcher
Restart=on-failure
RestartSec=3

[Install]
WantedBy=default.target
```

I also ran the wrapper direct and received:

```
14:21:47 [daemon(57987)] [INFO] reading configs from: "/home/dustin/.config/espanso"
14:21:47 [daemon(57987)] [INFO] reading packages from: "/home/dustin/.config/espanso/match/packages"
14:21:47 [daemon(57987)] [INFO] using runtime dir: "/home/dustin/.cache/espanso"
14:21:47 [daemon(57987)] [INFO] system info: NixOS v23.11 - kernel: 6.1.62
14:21:47 [daemon(57987)] [WARN] keyboard layout watcher couldn't determine active layout.
14:21:47 [daemon(57987)] [INFO] watching for changes in path: "/home/dustin/.config/espanso"
14:21:47 [daemon(57987)] [INFO] espanso version: 2.1.8
14:21:47 [daemon(57987)] [INFO] spawning the worker process...
14:21:47 [daemon(57987)] [INFO] binded to IPC unix socket: /home/dustin/.cache/espanso/espansodaemonv2.sock
14:21:47 [worker(57993)] [INFO] reading configs from: "/home/dustin/.config/espanso"
14:21:47 [worker(57993)] [INFO] reading packages from: "/home/dustin/.config/espanso/match/packages"
14:21:47 [worker(57993)] [INFO] using runtime dir: "/home/dustin/.cache/espanso"
14:21:47 [worker(57993)] [INFO] system info: NixOS v23.11 - kernel: 6.1.62
14:21:47 [worker(57993)] [INFO] binded to IPC unix socket: /home/dustin/.cache/espanso/espansoworkerv2.sock
14:21:47 [worker(57993)] [INFO] using WaylandAppInfoProvider
14:21:47 [worker(57993)] [WARN] EVDEV backend is being used, but without enabling linux capabilities.
14:21:47 [worker(57993)] [INFO] monitoring the status of the daemon process
14:21:47 [worker(57993)] [WARN]   Although you CAN run espanso EVDEV backend as root, it's not recommended due
14:21:47 [worker(57993)] [WARN]   to security reasons. Espanso supports linux capabilities to limit the attack surface
14:21:47 [worker(57993)] [WARN]   area by only leveraging on the CAP_DAC_OVERRIDE capability (needed to work with
14:21:47 [worker(57993)] [WARN]   /dev/input/* devices to detect and inject text) and disabling it as soon as the
14:21:47 [worker(57993)] [WARN]   initial setup is completed.
14:21:47 [worker(57993)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
14:21:47 [worker(57993)] [INFO] using EVDEVSource
14:21:47 [worker(57993)] [ERROR] Unable to open EVDEV devices, this usually has to do with permissions.
14:21:47 [worker(57993)] [ERROR] You can either add the current user to the 'input' group or run espanso as root
14:21:47 [worker(57993)] [ERROR] thread 'engine thread' panicked at 'failed to initialize detector module: detection source initialization failed': espanso/src/cli/worker/engine/mod.rs:139
14:21:47 [worker(57993)] [ERROR] Unable to block the LinuxEventLoop: receiving on an empty and disconnected channel
14:21:47 [worker(57993)] [ERROR] thread 'main' panicked at 'unable to run main eventloop: receiving on an empty and disconnected channel': espanso/src/cli/worker/mod.rs:160
14:21:47 [daemon(57987)] [ERROR] received unexpected exit code from worker 101, exiting
thread 'main' panicked at 'failed to launch daemon: unexpected error, 'espanso daemon' returned a non-zero exit code.', espanso/src/cli/launcher/mod.rs:213:45
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

Thank you.
