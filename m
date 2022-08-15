From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: allow disabling cone mode for sparse checkouts
Date: Mon, 15 Aug 2022 07:12:17 +0000
Message-ID: <185150.c1214692471@nixpkgs.nixlore.dev>
In-Reply-To: <185150@nixpkgs.nixlore.dev>
References: <185150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185150#issuecomment-1214692471
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This apparently broke [hydra.nixos.org/build/187369433](https://hydra.nixos.org/build/187369433)

On Linux, it fails due to a FOD hash mismatch, but on Darwin, it succeeds. The hash on Linux is identical to the old hash.

The only thing that differentiates the [logs on Linux](https://hydra.nixos.org/log/fjmqcjpgf96ghhj8kwxkgb762gsm7mm0-source.drv) from the ones on Darwin is that the Darwin ones look like this:
```
exporting https://github.com/gvolpe/BeautyLine.git (rev 0.0.4) into /nix/store/kmr6nx7as7h6qfknyrlabz0jf7lvxdzw-source
Initialized empty Git repository in /nix/store/kmr6nx7as7h6qfknyrlabz0jf7lvxdzw-source/.git/
remote: Enumerating objects: 63, done.
remote: Counting objects: 100% (63/63), done.
remote: Compressing objects: 100% (43/43), done.
remote: Total 63 (delta 19), reused 48 (delta 5), pack-reused 0
Receiving objects: 100% (63/63), 146.70 KiB | 6.67 MiB/s, done.
Resolving deltas: 100% (19/19), done.
From https://github.com/gvolpe/BeautyLine
 * tag               0.0.4      -> FETCH_HEAD
remote: Enumerating objects: 1958, done.
remote: Counting objects: 100% (1958/1958), done.
remote: Compressing objects: 100% (1001/1001), done.
remote: Total 1958 (delta 36), reused 1957 (delta 36), pack-reused 0
Receiving objects: 100% (1958/1958), 2.01 MiB | 15.13 MiB/s, done.
Resolving deltas: 100% (36/36), done.
T       BeautyLine-V3/apps/scalable/Anatine.svg
T       BeautyLine-V3/apps/scalable/Blender.svg
M       BeautyLine-V3/apps/scalable/Caprine.svg
T       BeautyLine-V3/apps/scalable/Darktable.svg
M       BeautyLine-V3/apps/scalable/Dictionary.svg
M       BeautyLine-V3/apps/scalable/FoxitReader.svg
M       BeautyLine-V3/apps/scalable/GMail-mail.google.com.svg
T       BeautyLine-V3/apps/scalable/GitKraken.svg
M       BeautyLine-V3/apps/scalable/Gnome-Notes.svg
M       BeautyLine-V3/apps/scalable/Gnome-Photos.svg
T       BeautyLine-V3/apps/scalable/Nextcloud.svg
M       BeautyLine-V3/apps/scalable/Nocturn.svg
M       BeautyLine-V3/apps/scalable/Pithos.svg
M       BeautyLine-V3/apps/scalable/ScudCloud.svg
M       BeautyLine-V3/apps/scalable/Spotify.svg
T       BeautyLine-V3/apps/scalable/Stacer.svg
T       BeautyLine-V3/apps/scalable/TeamViewer.svg
M       BeautyLine-V3/apps/scalable/Terminal-tango.svg
T       BeautyLine-V3/apps/scalable/Terminal.svg
T       BeautyLine-V3/apps/scalable/Termius.svg
M       BeautyLine-V3/apps/scalable/com.github.lpereira.HardInfo.svg
M       BeautyLine-V3/apps/scalable/com.github.thezbyg.Gpick.svg
M       BeautyLine-V3/apps/scalable/com.github.wjaguar.mtPaint.svg
M       BeautyLine-V3/apps/scalable/com.gnome.Software.svg
M       BeautyLine-V3/apps/scalable/gEcrit.svg
M       BeautyLine-V3/apps/scalable/mintUpdate.svg
M       BeautyLine-V3/apps/scalable/nl.hjdskes.Gcolor3.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Baobab.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Bijiben.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Books.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Calendar.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Cheese.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Clocks.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Documents.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Epiphany.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Files.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Games.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Lollypop.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Music.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Photos.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Polari.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Software.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Todo.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Totem.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Tweaks.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Weather.Application.svg
M       BeautyLine-V3/apps/scalable/org.gnome.Weather.svg
M       BeautyLine-V3/apps/scalable/org.kde.Gwenview.svg
M       BeautyLine-V3/apps/scalable/org.kde.plasma.showActivityManager.svg
M       BeautyLine-V3/apps/scalable/org.xfce.Parole.svg
M       BeautyLine-V3/mimetypes/scalable/application-vnd.ms-powerpoint.presentation.macroEnabled.12.svg
Switched to a new branch 'fetchgit'
removing `.git'...
```

Notice the `T ...` and `M ...`. I have no clue what those mean, or why they would only show up on Darwin. 😕
(I do recall seeing this during the creation of this PR, but I shrugged it off since I have no clue what it means, and didn't realize it was only happening on Darwin.)
