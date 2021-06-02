From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.27 -> 0.3.30
Date: Wed, 02 Jun 2021 02:16:27 +0000
Message-ID: <125311.c852659414@nixpkgs.nixlore.dev>
In-Reply-To: <125311@nixpkgs.nixlore.dev>
References: <125311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125311#issuecomment-852659414
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cycle is as follows:

- `$lib/lib/libpipewire-0.3.so.0.328.0` → `$out/etc/pipewire`
- `$out/bin/pw-jack` → `LD_LIBRARY_PATH=$jack/lib`
- `$jack` → `$lib` – this one is reasonable

`-Dsysconfdir=/etc` in `mesonFlags` in lieu of `-Dpipewire_config_dir=/etc/pipewire` does seem to help but there is a new out ↔ lib cycle.

I would suggest moving the config to lib:

```patch
--- a/meson.build
+++ b/meson.build
@@ -37,7 +37,7 @@ pipewire_localedir = prefix / get_option('localedir')
 pipewire_sysconfdir = prefix / get_option('sysconfdir')
 
 pipewire_configdir = pipewire_sysconfdir / 'pipewire'
-pipewire_confdatadir = pipewire_datadir / 'pipewire'
+pipewire_confdatadir = prefix / get_option('libdir') / 'share' / 'pipewire'
 modules_install_dir = pipewire_libdir / pipewire_name
 
 if host_machine.system() == 'linux'
```
