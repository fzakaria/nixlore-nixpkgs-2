From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.8.4 > 1.9.2
Date: Tue, 20 Sep 2022 10:54:58 +0000
Message-ID: <188839.rc975200315@nixpkgs.nixlore.dev>
In-Reply-To: <188839.rc957739753@nixpkgs.nixlore.dev>
References: <188839@nixpkgs.nixlore.dev> <188839.rc957739753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188839#discussion_r975200315
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tiled/default.nix b/pkgs/applications/editors/tiled/default.nix
> @@ -1,19 +1,61 @@
> [...]
> +  buildInputs = [ qtEnv ];
> +
> +  outputs = [ "out" "dev" ];
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    qbs setup-qt --settings-dir . ${qtEnv}/bin/qmake qtenv

`qbs` uses `qmake` just for finding Qt installation prefix and does not respect `QMAKEPATH`. I setup `qbs` to use qmake from `PATH` first but it fails with 

```
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Concurrent.so.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Concurrent.so.5.15.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Core.so.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Core.so.5.15.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Gui.so.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Gui.so.5.15.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Network.so.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Network.so.5.15.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Qml.so.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Qml.so.5.15.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Svg.so.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Svg.so.5.15.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Widgets.so.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5Widgets.so.5.15.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5DBus.so.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5DBus.so.5.15.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5XcbQpa.so.5' does not exist.
/build/source/dist/distribute.qbs:53:16 File '/nix/store/gg6b5gfmyhqk5l08bjswrhijzr1bfa1p-qtbase-5.15.5-dev/lib/libQt5XcbQpa.so.5.15.5' does not exist.
```

It thinks all Qt files are installed in `dev` prefix and tries to find them. `qbs` doesn't support multi-prefix Qt installations like we have.
