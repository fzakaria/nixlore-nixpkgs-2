From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Waf: refactor
Date: Sat, 02 Sep 2023 16:44:59 +0000
Message-ID: <249251.c1703885677@nixpkgs.nixlore.dev>
In-Reply-To: <249251@nixpkgs.nixlore.dev>
References: <249251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249251#issuecomment-1703885677
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libjack2` fails to build (both native and cross):
```
waf: error: no such option: --sbindir
```

On master I see:
```
configure flags: --prefix=/nix/store/dm1lsr8ywyc64x3wgriiqmd1mpsm532c-libjack2-1.9.22 --classic --autostart=dbus --dbus configure
```

On staging, I see:
```
configure flags: --prefix=/nix/store/zf1b3sw1c4sy8i0fx94k6is9j6zaji98-libjack2-1.9.22 --bindir=/nix/store/zf1b3sw1c4sy8i0fx94k6is9j6zaji98-libjack2-1.9.22/bin --sbindir=/nix/store/zf1b3sw1c4sy8i0fx94k6is9j6zaji98-libjack2-1.9.22/sbin --includedir=/nix/store/kp7l18845jvywbxbc6jh18gl5fncdkq4-libjack2-1.9.22-dev/include --oldincludedir=/nix/store/kp7l18845jvywbxbc6jh18gl5fncdkq4-libjack2-1.9.22-dev/include --mandir=/nix/store/zf1b3sw1c4sy8i0fx94k6is9j6zaji98-libjack2-1.9.22/share/man --infodir=/nix/store/zf1b3sw1c4sy8i0fx94k6is9j6zaji98-libjack2-1.9.22/share/info --docdir=/nix/store/zf1b3sw1c4sy8i0fx94k6is9j6zaji98-libjack2-1.9.22/share/doc/libjack2 --libdir=/nix/store/zf1b3sw1c4sy8i0fx94k6is9j6zaji98-libjack2-1.9.22/lib --libexecdir=/nix/store/zf1b3sw1c4sy8i0fx94k6is9j6zaji98-libjack2-1.9.22/libexec --localedir=/nix/store/zf1b3sw1c4sy8i0fx94k6is9j6zaji98-libjack2-1.9.22/share/locale --classic --autostart=dbus --dbus configure
```

I haven't identified the commit that causes this failure, but it seems related (edit: https://github.com/NixOS/nixpkgs/pull/250889 is the cause).
