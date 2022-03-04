From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireplumber: config cannot be loaded from /etc
Date: Fri, 04 Mar 2022 08:05:30 +0000
Message-ID: <162729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162729
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
WirePlumber doesn't seem to be able to load configuration files from `/etc/wireplumber`.
It's possible that I'm doing something wrong, but what I've found so far leads me to believe that wireplumber is looking in the wrong place.

For reference, I have the following in `/etc/wireplumber/bluetooth.lua.d/60-hw-volume.lua`:
```lua
bluez_monitor.properties = { ["bluez5.enable-hw-volume"] = false }
```
WirePlumber doesn't read this config. Moving the file to `~/.config/wireplumber` works.

### Additional context
Running `strace` shows that WirePlumber is looking in the wrong place for its configuration files (`$out/etc` instead of `/etc`):
```console
Temp λ strace wireplumber 2>| rg /etc/wireplumber
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/wireplumber.conf", 0x7ffd03453c10, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/main.lua", 0x7ffd03453550, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/main.lua.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/suspend-node.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/monitors/alsa.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/monitors/alsa-midi.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/intended-roles.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/default-routes.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/access/access-portal.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/access/access-default.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/restore-stream.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/monitors/v4l2.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/policy.lua", 0x7ffd03453550, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/policy.lua.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/policy-node.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/policy-endpoint-client.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/create-item.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/policy-bluetooth.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/policy-endpoint-client-links.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/static-endpoints.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/policy-endpoint-device.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/bluetooth.lua", 0x7ffd03453550, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/bluetooth.lua.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/nix/store/9vlck4bc7nvw4pa972cjxizkw0an45bi-wireplumber-0.4.8/etc/wireplumber/scripts/monitors/bluez.lua", 0x7ffd03453480, 0) = -1 ENOENT (No such file or directory)
```

The [WirePlumber docs](https://pipewire.pages.freedesktop.org/wireplumber/configuration/locations.html) say the following about the configuration directory:

> WirePlumber’s default locations of its configuration files are determined at compile time by the build system. Typically, those end up being `$XDG_CONFIG_DIR/wireplumber`, `/etc/wireplumber`, and `/usr/share/wireplumber`, in that order of priority.
>
> In more detail, the latter two are controlled by the `--sysconfdir` and `--datadir` meson options. When those are set to an absolute path, such as `/etc`, the location of the configuration files is set to be `$sysconfdir/wireplumber`. When set to a relative path, such as `etc`, then the installation prefix (`--prefix`) is prepended to the path: `$prefix/$sysconfdir/wireplumber`

…this can be found in `build.meson`:

https://github.com/PipeWire/wireplumber/blob/b95da3393c0573a31b51e6e8f8f06f059abf206a/meson.build#L19

…which is referenced here:

https://github.com/PipeWire/wireplumber/blob/b95da3393c0573a31b51e6e8f8f06f059abf206a/lib/wp/meson.build#L108

Unfortunately, I wasn't able to figure it out in the limited time I had tonight so I thought I'd open an issue describing what I'd found out so far to see if anyone else has ideas.

### Notify maintainers
@K900 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.8-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(alex): `"home-manager, nixpkgs-21.11pre326226.47b36ad103a"`
 - nixpkgs: `/home/alex/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162729
