From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libinput.mouse.middleEmulation not working anymore
Date: Fri, 27 Jan 2023 09:54:46 +0000
Message-ID: <212931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212931
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I set `services.xserver.libinput.mouse.middleEmulation = true;` to fake a middle mouse button click by pressing simultaneously left and right, like:
```
  services.xserver.libinput = {
    enable = true;
    mouse = {
      middleEmulation = true;
    };
  };
```
the middle emulation does not work (or rather, it works on my touchpad but not on my USB mouse). As far as I can remember, it used to work on 1ffba9f2f68.

If I manually list the props, it's indeed disabled:
```
$ xinput list-props 10
Device 'HP 280M HP 280 Silent Wireless Mouse':
        …
        libinput Middle Emulation Enabled (336):        0
        libinput Middle Emulation Enabled Default (337):        0
```
and I can successfully enable it with:
```
$ xinput set-prop 10 "libinput Middle Emulation Enabled" 1
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the aforementionned option
2. Plug a USB mouse.
3. Click with right + left.

### Expected behavior
The right+left click should produce a middle mouse click (for instance in blender, you can rotate the view this way by keeping the middle mouse button pressed).

### Notify maintainers

Pinging the last people that touches relevant lines,
@eskimor @nh2 @thiagokokada @SuperSandro2000

### Metadata

I'm building my system on nixos unstable 6dccdc458512abce8d19f74195bb20fdb067df50

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212931
