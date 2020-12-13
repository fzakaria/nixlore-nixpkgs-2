From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-wayland: ScreenCast by pipewire stopped working after upgrade to version 83
Date: Sun, 13 Dec 2020 10:29:44 +0000
Message-ID: <106812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106812
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After pipewire was inlined through the fedora patches introduced in https://github.com/NixOS/nixpkgs/pull/104260/commits/77ad15ac6f5967efb956449341a1cc62a4b349c6, it is missing in the `rpath` of the resulting firefox binary. Hence the ScreenCast capability stopped working.

Adding `libpipewire-0.3.so` by `patchelf --add--needed` brings back the ScreenCast capability to firefox running under wayland with pipewire support.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106812
