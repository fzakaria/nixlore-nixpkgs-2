From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: wezterm
Date: Sun, 15 Nov 2020 23:26:39 +0000
Message-ID: <90696.c727656257@nixpkgs.nixlore.dev>
In-Reply-To: <90696@nixpkgs.nixlore.dev>
References: <90696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90696#issuecomment-727656257
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently tried to build it following the [docs](https://wezfurlong.org/wezterm/install/source.html).  I tried to figure out how the dependencies are called on nixos.  The [`get-deps` script](https://github.com/wez/wezterm/blob/master/get-deps) is only for other distros.

This is my attempt 
```
nix-shell --run "cargo build --release" -p cargo gcc cmake dbus fontconfig pkgconf python3 wayland libxkbcommon xorg.libX11 xorg.xcbutilkeysyms xorg.xcbutilwm dbus_libs
```
but it fails when trying to compile the [x11 crate](https://crates.io/crates/x11) and the [libdbus-sys crate](https://crates.io/crates/libdbus-sys). Do you know which package I need to use on nixos to compile that?
