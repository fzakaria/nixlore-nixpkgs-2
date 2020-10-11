From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zeroad/0ad crashes when starting
Date: Sun, 11 Oct 2020 16:24:30 +0000
Message-ID: <100256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100256
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Bug**

The game fails during startup with two similar error messages:

(2 in 3 tries it crashes with):
X connection to :0 broken (explicit kill or server shutdown). and I hear music playing but no graphics. Other graphics applications (e.g. xonotic-sdl) and 3d acceleration work flawlessly otherwise.

(1 in 3 tries it crashes with):
[xcb] Unknown sequence number while processing queue
[xcb] Most likely this is a multi-threaded client and XInitThreads has not been called
[xcb] Aborting, sorry about that.
0ad: xcb_io.c:260: poll_for_event: Assertion `!xcb_xlib_threads_sequence_lost' failed.

in this case I hear no music.

**To Reproduce**
nix-shell -p zeroad --run 0ad

pressing CTRL+C and C to continue until it finally crashes

**Expected behavior**

having the game start

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
[0ad.log](https://github.com/NixOS/nixpkgs/files/5361405/0ad.log)
[userreport_hwdetect.txt](https://github.com/NixOS/nixpkgs/files/5361406/userreport_hwdetect.txt)
[system_info.txt](https://github.com/NixOS/nixpkgs/files/5361414/system_info.txt)
[crashlog.txt](https://github.com/NixOS/nixpkgs/files/5361415/crashlog.txt)


no meta.maintainers on this package so I selected 3 people from recent commits in https://github.com/NixOS/nixpkgs/tree/master/pkgs/games/0ad

@abbradar
@peterhoeg 
@xeji
 

**Metadata**

cthulhu% nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.69, NixOS, 20.09beta992.7badbf18c45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(zeri): `"nixos-20.03.3107.067d8e6c9f4, unstable-21.03pre246062.420f89ceb26"`
 - channels(root): `"nixos-20.09beta992.7badbf18c45"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100256
