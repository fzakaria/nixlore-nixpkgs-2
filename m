From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Thu, 03 Oct 2024 07:11:27 +0000
Message-ID: <249364.c2390686018@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2390686018
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This the log on an [Intel GPU Laptop](https://github.com/pbek/nixcfg/blob/2e46e5d08271330f2518f6312a6023c0c48ed98c/flake.nix#L230-L241):

```
08:03:32 [daemon(2161)] [INFO] reading configs from: "/home/omega/.config/espanso"
08:03:32 [daemon(2161)] [INFO] reading packages from: "/home/omega/.config/espanso/match/packages"
08:03:32 [daemon(2161)] [INFO] using runtime dir: "/home/omega/.cache/espanso"
08:03:32 [daemon(2161)] [INFO] system info: NixOS v24.11 - kernel: 6.6.52
08:03:32 [daemon(2161)] [WARN] keyboard layout watcher couldn't determine active layout.
08:03:32 [daemon(2161)] [INFO] watching for changes in path: "/home/omega/.config/espanso"
08:03:32 [daemon(2161)] [INFO] espanso version: 2.2.1
08:03:32 [daemon(2161)] [INFO] spawning the worker process...
08:03:32 [daemon(2161)] [INFO] binded to IPC unix socket: /home/omega/.cache/espanso/espansodaemonv2.sock
08:03:32 [worker(2175)] [INFO] reading configs from: "/home/omega/.config/espanso"
08:03:32 [worker(2175)] [INFO] reading packages from: "/home/omega/.config/espanso/match/packages"
08:03:32 [worker(2175)] [INFO] using runtime dir: "/home/omega/.cache/espanso"
08:03:32 [worker(2175)] [INFO] system info: NixOS v24.11 - kernel: 6.6.52
08:03:32 [worker(2175)] [INFO] binded to IPC unix socket: /home/omega/.cache/espanso/espansoworkerv2.sock
08:03:32 [worker(2175)] [INFO] using WaylandAppInfoProvider
08:03:32 [worker(2175)] [WARN] EVDEV backend is being used, but without enabling linux capabilities.
08:03:32 [worker(2175)] [WARN]   Although you CAN run espanso EVDEV backend as root, it's not recommended due
08:03:32 [worker(2175)] [INFO] monitoring the status of the daemon process
08:03:32 [worker(2175)] [WARN]   to security reasons. Espanso supports linux capabilities to limit the attack surface
08:03:32 [worker(2175)] [WARN]   area by only leveraging on the CAP_DAC_OVERRIDE capability (needed to work with
08:03:32 [worker(2175)] [WARN]   /dev/input/* devices to detect and inject text) and disabling it as soon as the
08:03:32 [worker(2175)] [WARN]   initial setup is completed.
08:03:32 [worker(2175)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
08:03:32 [worker(2175)] [INFO] using EVDEVSource
08:03:32 [worker(2175)] [INFO] Querying modifier status...
08:03:33 [worker(2175)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
08:03:33 [worker(2175)] [INFO] using EVDEVInjector
08:03:33 [worker(2175)] [INFO] using WaylandFallbackClipboard
08:03:33 [worker(2175)] [WARN] Can't read from device /dev/input/event20, this error usually means the device has been disconnected, removing from epoll.
08:03:35 [worker(2175)] [ERROR] Unable to show notification: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
09:05:09 [daemon(2161)] [INFO] configuration change detected, restarting worker process...
09:05:09 [worker(2175)] [INFO] engine eventloop has terminated, propagating exit event...
09:05:09 [worker(2175)] [INFO] waiting for engine exit mode...
09:05:09 [worker(2175)] [INFO] exiting worker process...
09:05:09 [daemon(2161)] [INFO] spawning the worker process...
09:05:09 [worker(67671)] [INFO] reading configs from: "/home/omega/.config/espanso"
09:05:09 [worker(67671)] [INFO] reading packages from: "/home/omega/.config/espanso/match/packages"
09:05:09 [worker(67671)] [INFO] using runtime dir: "/home/omega/.cache/espanso"
09:05:09 [worker(67671)] [INFO] system info: NixOS v24.11 - kernel: 6.6.52
09:05:09 [worker(67671)] [INFO] binded to IPC unix socket: /home/omega/.cache/espanso/espansoworkerv2.sock
09:05:09 [worker(67671)] [INFO] using WaylandAppInfoProvider
09:05:09 [worker(67671)] [WARN] EVDEV backend is being used, but without enabling linux capabilities.
09:05:09 [worker(67671)] [INFO] monitoring the status of the daemon process
09:05:09 [worker(67671)] [WARN]   Although you CAN run espanso EVDEV backend as root, it's not recommended due
09:05:09 [worker(67671)] [WARN]   to security reasons. Espanso supports linux capabilities to limit the attack surface
09:05:09 [worker(67671)] [WARN]   area by only leveraging on the CAP_DAC_OVERRIDE capability (needed to work with
09:05:09 [worker(67671)] [WARN]   /dev/input/* devices to detect and inject text) and disabling it as soon as the
09:05:09 [worker(67671)] [WARN]   initial setup is completed.
09:05:09 [worker(67671)] [WARN] unable to determine keyboard layout automatically, please explicitly specify it in the configuration.
09:05:09 [worker(67671)] [INFO] using EVDEVSource
09:05:10 [worker(67671)] [INFO] Querying modifier status...
```

On my [main working machine](https://github.com/pbek/nixcfg/blob/2e46e5d08271330f2518f6312a6023c0c48ed98c/flake.nix#L202-L217), I switched back to X11, because not having Espanso is not an option. 😁
So I currently can't do an `espanso log` there.

They use almost the same nixcfg (see above links).
