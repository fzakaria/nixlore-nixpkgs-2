From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GNOME updates 2023-06-09 (staging)
Date: Fri, 09 Jun 2023 11:48:52 +0000
Message-ID: <236817.c1584449779@nixpkgs.nixlore.dev>
In-Reply-To: <236817@nixpkgs.nixlore.dev>
References: <236817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236817#issuecomment-1584449779
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:man_shrugging: 2.48.2 actually does not build because we are [under the case of](https://gitlab.gnome.org/GNOME/at-spi2-core/-/blob/AT_SPI2_CORE_2_48_2/bus/meson.build#L69) `get_option('dbus_broker') != 'default'` and `get_option('default_bus') == 'dbus-daemon'`, so `dependency('libsystemd')` is not decalared

```
[129/292] Linking target bus/at-spi-bus-launcher
FAILED: bus/at-spi-bus-launcher 
gcc  -o bus/at-spi-bus-launcher bus/at-spi-bus-launcher.p/at-spi-bus-launcher.c.o -Wl,--as-needed -Wl,--no-undefined -Wl,--start-group /nix/store/wdqklc0xcyjz1v77fvnzydn6dphyaf20-glib-2.76.2/lib/libgio-2.0.so /nix/store/wdqklc0xcyjz1v77fvnzydn6dphyaf20-glib-2.76.2/lib/libgobject-2.0.so /nix/store/wdqklc0xcyjz1v77fvnzydn6dphyaf20-glib-2.76.2/lib/libglib-2.0.so /nix/store/5kkhv0vh2daa9fqrv2s9i3zmwhg7g1h7-libX11-1.8.4/lib/libX11.so /nix/store/ks4dlb95gmlziv3jgn8hfq7ay0gazprw-libXtst-1.2.3/lib/libXtst.so /nix/store/5hdjhhhpnzsvhincscy7j35r5gscsfpl-libXi-1.8/lib/libXi.so -Wl,--end-group
/nix/store/shw0b6wv2xdvyj71b1fj147i83awrqfz-binutils-2.40/bin/ld: bus/at-spi-bus-launcher.p/at-spi-bus-launcher.c.o: in function `ensure_a11y_bus.isra.0':
at-spi-bus-launcher.c:(.text+0xf43): undefined reference to `sd_pid_get_user_unit'
collect2: error: ld returned 1 exit status
```
