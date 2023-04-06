From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apptainer Cannot open pixbuf loader module file
Date: Thu, 06 Apr 2023 11:35:20 +0000
Message-ID: <224828.c1498924642@nixpkgs.nixlore.dev>
In-Reply-To: <224828@nixpkgs.nixlore.dev>
References: <224828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224828#issuecomment-1498924642
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I solve the problem. It's the XDG_DATA_DIRS environment variable.

After commenting out the above-mentioned file deletion commands, the error message becomes
```
Gtk:ERROR:../../../../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /org/gtk/libgtk/icons/16x16/status/image-missing.png: 无法识别的图像文件格式 (gdk-pixbuf-error-quark, 3)
```
which means `Unrecognized image file format`.

After some web searching, I saw some articles mentioning the environment variable XDG_DATA_DIRS, which also appears often in Nixpkgs code and issues.

https://askubuntu.com/questions/1351607/gtk-warning-could-not-load-a-pixbuf-from-icon-theme

In POSIX environment following FHS, the XDG_DATA_DIRS is usually set to `/usr/local/share:/usr/share`. But as you might have heard, Nix doesn't follow FHS, so the related variables are set otherwise, and that somewhat affects the guest system inside the container (probably through some configuration files or rc files inside the home directory). This can be verified by running

```sh
apptainer exec wechat-web-devtools.sif bash -c "echo \$XDG_DATA_DIRS"
```

Now, enter the shell by
```sh
apptainer exec wechat-web-devtools.sif bash
```
and
```console
Apptainer> XDG_DATA_DIRS=/usr/local/share:/usr/share
Apptainer> export XDG_DATA_DIRS
Apptainer> /opt/apps/github.cytle.wechat-web-devtools/files/bin/wechat-devtools
```

and voilà! A GUI app that can open the file selector without crashing.

So forget about `--bind /nix/store`. Just add

```singularity
%environment
    XDG_DATA_DIRS=/usr/local/share:/usr/share
```
to the def file, and you're good to go!
