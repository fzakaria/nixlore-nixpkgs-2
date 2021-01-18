From: "12Boti" <12Boti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mindustry fails to start
Date: Mon, 18 Jan 2021 16:28:38 +0000
Message-ID: <109798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109798
X-GitHub-Login: 12Boti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to launch mindustry, I get this output:
```
[nix-shell:~]$ mindustry
sh: xdg-mime: command not found
[I] Initialized Discord rich presence.
Exception in thread "main" java.lang.NoClassDefFoundError: Could not initialize class arc.backend.sdl.jni.SDL
	at mindustry.desktop.DesktopLauncher.message(DesktopLauncher.java:316)
	at mindustry.desktop.DesktopLauncher.lambda$handleCrash$8(DesktopLauncher.java:177)
	at mindustry.desktop.DesktopLauncher.handleCrash(DesktopLauncher.java:177)
	at mindustry.desktop.DesktopLauncher.main(DesktopLauncher.java:45)
```

Additionally, after failing to launch, mindustry leaves a file named `libsdl-arc64.so` in the current directory.

**To Reproduce**
Steps to reproduce the behavior:
```
$ nix-shell --pure -p mindustry --run mindustry
```

**Expected behavior**
Mindustry should start without error and show the title screen.

**Notify maintainers**
@fgaz @petabyteboy

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.87, NixOS, 20.09.2538.0cfd08f4881 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(boti): `""`
 - channels(root): `"nixos-21.03pre263901.68398d2dd50"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109798
