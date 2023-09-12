From: "altwazar" <altwazar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope: not sure how to set capabilities since it uses bubblewrap
Date: Tue, 12 Sep 2023 02:44:45 +0000
Message-ID: <208936.c1714881853@nixpkgs.nixlore.dev>
In-Reply-To: <208936@nixpkgs.nixlore.dev>
References: <208936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208936#issuecomment-1714881853
X-GitHub-Login: altwazar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nrdxp there is option `programs.gamescope.capSysNice = true;`, but bwrap stop execution in some cases.
For example on nixos unstable:
```
❯ gamescope steam
wlserver: [backend/headless/backend.c:68] Creating headless backend
vulkan: selecting physical device 'AMD Radeon RX 550 / 550 Series (RADV POLARIS12)': queue family 1
vulkan: physical device does not support DRM format modifiers
vulkan: supported DRM formats for sampling usage:
vulkan:   AR24 (0x34325241)
vulkan:   XR24 (0x34325258)
vulkan:   AB24 (0x34324241)
vulkan:   XB24 (0x34324258)
vulkan:   NV12 (0x3231564E)
vulkan:   AB4H (0x48344241)
vulkan:   XB4H (0x48344258)
vulkan:   AB48 (0x38344241)
vulkan:   XB48 (0x38344258)
vulkan:   AB30 (0x30334241)
vulkan:   XB30 (0x30334258)
vulkan:   AR30 (0x30335241)
vulkan:   XR30 (0x30335258)
wlserver: Running compositor on wayland display 'gamescope-0'
wlserver: [backend/headless/backend.c:16] Starting headless backend
wlserver: [xwayland/sockets.c:63] Failed to bind socket @/tmp/.X11-unix/X0: Address already in use
wlserver: [xwayland/server.c:108] Starting Xwayland on :2
wlserver: [types/wlr_compositor.c:673] New wlr_surface 0x15c35e0 (res 0x179e350)
wlserver: [xwayland/server.c:273] Xserver is ready
pipewire: stream state changed: connecting
pipewire: stream state changed: paused
pipewire: stream available on node ID: 76
pipewire: renegotiating stream params (size: 1280x720)
bwrap: Unexpected capabilities but not setuid, old file caps config?
```
Same with lutris, steam-run.
