From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave: the build without gui has a desktop icon that doesn't work
Date: Sat, 22 May 2021 07:13:16 +0000
Message-ID: <123959.c846366951@nixpkgs.nixlore.dev>
In-Reply-To: <123959@nixpkgs.nixlore.dev>
References: <123959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123959#issuecomment-846366951
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the issue with `octaveFull` - For me here on Gnome, both these commands launch the gui:

```
gio launch $(nix-build -A octaveFull)/share/applications/org.octave.Octave.desktop
nix-shell -p octaveFull --run "octave --gui"
```

Regarding the desktop icon issue, I think it does make sense for an Octave build that doesn't include gui support (the `octave` attribute), to have a desktop launcher. Though I agree that currently it does nothing and hence it doesn't make sense to have it. It should be changed a bit IMO:

```diff
diff --git i/org.octave.Octave.desktop w/org.octave.Octave.desktop
index dc3528a6528..275db3a82f9 100644
--- i/org.octave.Octave.desktop
+++ w/org.octave.Octave.desktop
@@ -11,9 +11,9 @@ Comment[nl]=Interactieve programmeeromgeving voor numerieke berekeningen
 Comment[pt]=Ambiente de programação interativo para computação numérica
 Comment[zh]=数值计算交互式编程环境
 TryExec=/nix/store/5ljp79b39ldhzngk4in7fwcqsqj4ndkd-octave-6.2.0/bin/octave
-Exec=/nix/store/5ljp79b39ldhzngk4in7fwcqsqj4ndkd-octave-6.2.0/bin/octave --gui %f
+Exec=/nix/store/5ljp79b39ldhzngk4in7fwcqsqj4ndkd-octave-6.2.0/bin/octave %f
 Icon=octave
-Terminal=false
+Terminal=true
 Type=Application
 Categories=Education;Science;Math;
 StartupNotify=false
```

I'm considering this is something worth suggesting upstream.
