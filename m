From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_how_to_install_Maplesoft_Maple_2019.0_on_Linux_by_any_way?= =?utf-8?q?=EF=BC=9F?=
Date: Fri, 14 Apr 2023 08:25:11 +0000
Message-ID: <97498.c1508128607@nixpkgs.nixlore.dev>
In-Reply-To: <97498@nixpkgs.nixlore.dev>
References: <97498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97498#issuecomment-1508128607
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone meeting this in the future, you can now use [`toolbox`](https://github.com/containers/toolbox) to do this easily with OCI containers and podman. First set `virtualization.podman.enable = true` and add `pkgs.toolbox` to your enviroment.

Follow below, changing the Fedora release to what is most recent. Right now its `37`.

```bash
$ toolbox create --release 37
...
$ toolbox enter --release 37
(toolbox) $ sudo dnf install lsb
...
(toolbox) $ exit
```

Install maple normally either inside the toolbox or trough `toolbox run` commands.

Finally you can edit the created desktop file, `~/.local/share/applications/maple2021.desktop`. Find the `Exec` line and edit it to something similar to:
```
Exec=/run/current-system/sw/bin/toolbox run --release 37 -- /opt/maple2021/bin/xmaple %f
```

Change accordingly to fit where you installed maple.

---

While this is not packaging for nix and essentially sidestepping NixOS entirely, i see it as a good compromise to allow non-free software that ships with custom Java, Python, and C libraries, all which depend on `lsb`, to be a good middle ground for allowing use.

---

Double aside! I spent about 5 hours total over this last week working on packaging this. Using `nix-alien`/`nix-autobahn`/`nix-ld` and `ldd` to build up a FHS for this. While i could get maple to start, it would not activate with generic [Missing host ID for license server](https://faq.maplesoft.com/s/article/Maple-is-not-activating-on-64-bit-Linux?language=en_US) errors. And i was unable to find further dependencies trough the mentioned tools above, and `lsb` installs over 500 packages itself, so its hard to reverse engineer.

My full list of packages for building the FHS ended at the following before i changed to the above `toolbox` method instead:
```
packages: fontconfig freetype stdenv.cc.cc glib zlib xorg.libXext xorg.libX11 xorg.libXrender xorg.libXtst xorg.libXi xorg.libICE xorg.libSM xorg.libXmu xorg.libXt xorg.libXrandr xorg.libXcursor xorg.libXxf86vm libglvnd alsaLib gnome2.pango gtk3 cairo gdk-pixbuf ffmpeg.lib gcc-unwrapped.lib libxcrypt motif
enviroment: export LD_LIBRARY_PATH="$PWD/bin.X86_64_LINUX:$PWD/jre.X86_64_LINUX/lib:$PWD/jre.X86_64_LINUX/lib/server"

```
