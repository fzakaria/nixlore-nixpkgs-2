From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: "Something has gone wrong." (cannot login)
Date: Fri, 09 Oct 2020 22:12:06 +0000
Message-ID: <100030.c706419997@nixpkgs.nixlore.dev>
In-Reply-To: <100030@nixpkgs.nixlore.dev>
References: <100030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100030#issuecomment-706419997
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, I don't think it's related to that (but I will still backport those fixes).
Your logs have mentions of `libGL` errors and because it only happens when you login I feel pretty certain this is a bug with the compositor. In particular a bug in a non maintained version of mutter :frowning: 

```
Oct 08 12:33:03 gaming gnome-session[1862]: libGL error: MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri)
Oct 08 12:33:03 gaming gnome-session[1862]: libGL error: failed to load driver: radeonsi
Oct 08 12:33:03 gaming gnome-session[1862]: libGL error: MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri)
Oct 08 12:33:03 gaming gnome-session[1862]: libGL error: failed to load driver: radeonsi
Oct 08 12:33:03 gaming gnome-session[1862]: libGL error: MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
Oct 08 12:33:03 gaming gnome-session[1862]: libGL error: failed to load driver: swrast
```

This might be a good indicator to check, does gnome work on this system? This also uses mutter, which will be a newer version.

Also, while I don't know a think about radeon or gpu's I do know there was a change we documented recently having to do with `hardware.opengl.packages` https://github.com/NixOS/nixpkgs/pull/100094
