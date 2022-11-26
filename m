From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix filelight
Date: Sat, 26 Nov 2022 15:43:54 +0000
Message-ID: <202990.c1328068486@nixpkgs.nixlore.dev>
In-Reply-To: <202990@nixpkgs.nixlore.dev>
References: <202990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202990#issuecomment-1328068486
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears these all ~innocuous errors that don't indicate unique issues with the running application. I am unsure why it works for you. As a quick check, does `filelight --version` return `filelight 22.08.3` for you?

### Kirigami warning

```bash
kf.kirigami: Failed to find a Kirigami platform plugin
```

Comes up for kirigami based apps when either `libsForQt5.qqc2-desktop-style` or `libsForQt5.qqc2-breeze-style` are not installed. ([some background](https://github.com/NixOS/nixpkgs/issues/79713)). It's the first error in the runtime packages error about KF5QQC2DesktopStyle. Technically adding `qqc2-desktop-style` removes the warning for `KF5QQC2DesktopStyle` but probably causes problems if it's added to `propogatedBuildInputs` if users want to use `qqc2-breeze-style`. (I'm not sure)

### Runtime deps

See the notes towards the end of https://github.com/NixOS/nixpkgs/pull/137669#issuecomment-926849319 and several other ~spooky references about [qmlplugindump](https://github.com/NixOS/nixpkgs/search?q=qmlplugindump) in nixpkgs.

My kde cmake extension understanding is limited. The [ecm_find_qmlmodule](https://api.kde.org/ecm/module/ECMFindQmlModule.html) call that adds these warnings wants to do things with the `qmlplugindump` at build time. 

It appears `systemsettings` has the same behaviour with the same cmake code [here](https://github.com/KDE/systemsettings/blob/b5379e9856e66b80b945e3f51936c0d59bd62d95/CMakeLists.txt#L62)

```bash
-- The following RUNTIME packages have not been found:

 * org.kde.kcm-QMLModule, QML module 'org.kde.kcm' is a runtime dependency.
```

### Plasma?

Given these are all runtime dependencies perhaps your system has them pulled in some other way? It appears just adding the libs to your environment isn't enough to avoid a crash. (often the case when running kde apps within `qt5ct` rather than the full desktop install)
```bash
>nix-shell --pure -p libsForQt5.kirigami2 libsForQt5.kquickcharts filelight
[nix-shell:~/local-nixpkgs]$ filelight
QQmlComponent: Component is not ready
Segmentation fault (core dumped)
```
