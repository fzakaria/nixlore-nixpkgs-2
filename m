From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Bind mount for /etc/resolv.conf fails often
Date: Fri, 22 Jul 2022 05:41:04 +0000
Message-ID: <126234.c1192203498@nixpkgs.nixlore.dev>
In-Reply-To: <126234@nixpkgs.nixlore.dev>
References: <126234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126234#issuecomment-1192203498
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm now encountering this with the Steam Deck UI (launch steam with `-steamos3 -steampal -steamdeck -gamepadui`). With `services.resolved.enable` I can trigger the `/etc/resolv.conf` error reliably by disconnecting and reconnecting to Wi-Fi, and I'm also seeing the same error but for `/etc/group` intermittently. Doing an strace yields the following weirdness:

```
5650  stat("/oldroot/etc/resolv.conf", {st_mode=S_IFREG|0644, st_size=920, ...}) = 0
5650  stat("/newroot", {st_mode=S_IFDIR|0755, st_size=380, ...}) = 0
5650  stat("/newroot/etc", {st_mode=S_IFDIR|0700, st_size=780, ...}) = 0
5650  stat("/newroot/etc/resolv.conf", 0x7ffd8fc42cc0) = -1 ENOENT (No such file or directory)
5650  creat("/newroot/etc/resolv.conf", 0444) = 4
5650  close(4)                          = 0
5650  mount("/oldroot/etc/resolv.conf", "/newroot/etc/resolv.conf", NULL, MS_BIND|MS_REC|MS_SILENT, NULL) = -1 ENOENT (No such file or directory)
5650  write(2, "bwrap: ", 7)            = 7
5650  write(2, "Can't bind mount /oldroot/etc/re"..., 69) = 69
5650  write(2, ": Unable to mount source on dest"..., 39) = 39
5650  write(2, ": No such file or directory", 27) = 27
5650  write(2, "\n", 1)                 = 1
5650  exit_group(1)                     = ?
```

```
bwrap: Can't bind mount /oldroot/etc/resolv.conf on /newroot/etc/resolv.conf: Unable to mount source on destination: No such file or directory
```
---

Edit: This is reproducible on the Desktop UI as well, if any of the two conditions is met:

1. Launch Steam with `steam -steamdeck`. This makes native Linux games use the newer ["scout-on-soldier"](https://github.com/ValveSoftware/steam-runtime/blob/master/doc/possible-designs.md#2018-ld_library_path-scout-runtime--newer-platform--scout-again=) runtime. You should see "Steam Deck Stable" in _Settings > Account > Beta participation_.
1. Use Proton Experimental. This uses new newer soldier runtime.

- `steam`:
  - Launch native Super Hexagon -> Success
  - Disconnect and reconnect to Wi-Fi using NetworkManager
  - Launch native Super Hexagon -> Success
- `steam -steamdeck`
  - Launch native Super Hexagon -> Success
  - Disconnect and reconnect to Wi-Fi using NetworkManager
    - `sudo rm /run/systemd/resolve/stub-resolv.conf && sudo systemctl restart systemd-resolved` triggers the issue as well
  - Launch native Super Hexagon -> Instant exit (the `/etc/resolv.conf` error above)

For Super Hexagon (native Linux):

- `steam`: `/home/zhaofeng/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=221640 -- /home/zhaofeng/.local/share/Steam/steamapps/common/Super Hexagon/./SuperHexagon`
- `steam -steamdeck`: `/home/zhaofeng/.local/share/Steam/ubuntu12_32/reaper SteamLaunch AppId=221640 -- /home/zhaofeng/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/_v2-entry-point --verb=waitforexitandrun -- /home/zhaofeng/.local/share/Steam/steamapps/common/SteamLinuxRuntime/scout-on-soldier-entry-point-v2 -- /home/zhaofeng/.local/share/Steam/steamapps/common/Super Hexagon/./SuperHexagon`
