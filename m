From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnuradio 3.9 is missing Qt5 wrapper
Date: Mon, 10 May 2021 20:53:02 +0000
Message-ID: <122486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122486
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Qt5 is not being wrapped in Gnuradio 3.9. I believe there is an error here: <https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/radio/gnuradio/wrapper.nix#L99>

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixos-unstable.gnuradio`
2. `gnuradio-companion`
3. Create a random source connected to a Qt GUI Sink
4. Execute the flow graph
```
Generating: '/home/erdnaxe/xxx/top_block.py'

Executing: /nix/store/ciidzqn1yxv6fn6b3ky877gsar2c43dr-python3-3.8.8-env/bin/python3.8 -u /home/erdnaxe/FCSC/Zodiaque/top_block.py

Warning: failed to XInitThreads()
gr::log 2021-05-10 22:47:20,348 :WARN: Matplotlib is a required dependency to use DistanceRadar and AzElPlot.  Please install matplotlib to use these blocks (https://matplotlib.org/)
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

>>> Done (return code -6)
```
**Expected behavior**
A Qt5 window should open with analysis tools.

**Screenshots**
![image](https://user-images.githubusercontent.com/2663216/117722872-eacd1980-b1e1-11eb-83b7-7338fe0b99cb.png)

**Notify maintainers**
@doronbehar @bjornfor @fpletz

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.114, NixOS, 20.09.4058.22612485a46 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(erdnaxe): `""`
 - channels(root): `"nixos-20.09.4058.22612485a46, home-manager-20.09, nixos-hardware, nixos-master, nixos-unstable-21.05pre281004.3d1a7716d7f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - pkgs.gnuradio
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122486
