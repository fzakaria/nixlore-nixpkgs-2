From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/pipewire: add transparent ALSA/PulseAudio/JACK support
Date: Sat, 19 Sep 2020 22:25:37 +0000
Message-ID: <93725.c695362246@nixpkgs.nixlore.dev>
In-Reply-To: <93725@nixpkgs.nixlore.dev>
References: <93725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93725#issuecomment-695362246
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that worked like a charm. Now onto the next problem... the wrappers still don't work. I can't help but feel the problem for me must be PEBCAK.

From within my GNOME/Wayland session:

```
$ echo $LD_LIBRARY_PATH 

```

...oddly, `LD_LIBRARY_PATH` is empty?

I checked to make sure I wasn't doing anything weird, but nothing that's currently active in my configuration twiddles with `LD_LIBRARY_PATH` or even `sessionVariables`. Hmm. Looking into how to debug this. (I did reboot already.)

---

edit: Still not really sure. Looks like it is getting set in pam-env as expected. Things mysteriously drop off as they nest.

```
$ nix run -I nixpkgs=/home/john/Sources/nixpkgs nixos.pstree -c pstree
-+= 00001 root systemd 
 |--= 03001 root /nix/store/sh66n2h1gp8z000vns63s14xsydpwyab-udisks-2.8.4/libexec/udisks2/udisksd 
 |--- 02791 john /nix/store/makb548mgn93zcangybi92w00w6fcwdc-gnome-keyring-3.36.0/bin/gnome-keyring-daemon --daemonize --login 
 |-+= 02781 john /nix/store/f6r3yar1zx1zrll52wmf300h8k8gibk8-systemd-246/lib/systemd/systemd --user 
 | |--= 05950 john /nix/store/ay77qbffrr7wy1vxy0xv95dggzzpr959-gvfs-1.44.1/libexec/gvfsd-metadata 
 | |-+= 05566 john /nix/store/gjyrwkmqii17g9fkm7pn5gql7k5n7dv4-vscode-1.48.2/lib/vscode/code --no-sandbox 
...
```

```sh
$ grep -q LD_LIBRARY_PATH /proc/1/environ && echo match # systemd
$ grep -q LD_LIBRARY_PATH /proc/3001/environ && echo match # udisksd
$ grep -q LD_LIBRARY_PATH /proc/2791/environ && echo match # gnome-keyring-daemon
match
$ grep -q LD_LIBRARY_PATH /proc/2781/environ && echo match # systemd --user
match
$ grep -q LD_LIBRARY_PATH /proc/5950/environ && echo match # gvfsd-metadata
match
$ grep -q LD_LIBRARY_PATH /proc/5566/environ && echo match # vscode
```

So for VSCode, it looks like it drops at gvfsd-metadata, which has the `LD_LIBRARY_PATH` but it doesn't seem to nest down.

Meanwhile...

```
$ nix run -I nixpkgs=/home/john/Sources/nixpkgs nixos.pstree -c pstree -p "$(pgrep gnome-shell)"
-+= 00001 root systemd 
 \-+= 02781 john /nix/store/f6r3yar1zx1zrll52wmf300h8k8gibk8-systemd-246/lib/systemd/systemd --user 
   \-+= 02851 john /nix/store/srahkjz60sc04218zvgxlywv8pjifbsm-gnome-shell-rt/bin/gnome-shell
```

```sh
$ grep -q LD_LIBRARY_PATH /proc/2781/environ && echo match # systemd --user
match
$ grep -q LD_LIBRARY_PATH /proc/2851/environ && echo match # systemd --user
```

So it seems it gets lost in gnome-shell.

I am pretty convinced my problem with the wrappers must somehow be on my end. If I jump into a VT, the environment variables are all there as expected. Something is clobbering `LD_LIBRARY_PATH`.

The volume controls inside gdm after boot are also broken, so I don't think it has to do with my per-user GNOME settings, unless it is expected that the pipewire wrappers won't (currently) activate over there.

---

edit 2: OK. I think I found the problem: #90201 - and with that, I can conclude it really doesn't have anything to do with this PR. However, I suspect it will be a problem for a reasonable subset of users. Though I am ordinarily running SwayWM, I would guess GNOME + Wayland is a pretty standard configuration, and as it is this is fairly broken right now.
