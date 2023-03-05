From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: fails to use gstreamer
Date: Sun, 05 Mar 2023 11:53:47 +0000
Message-ID: <207641.c1455069182@nixpkgs.nixlore.dev>
In-Reply-To: <207641@nixpkgs.nixlore.dev>
References: <207641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207641#issuecomment-1455069182
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to solve it again, and it feels like I'm only one step away from solving it...
So, remember I said that the sound works on Heroic? This is true only if the checkbox "Prefer system libraries" is unchecked. If it's checked, then the sound won't work anymore.
You know the main reason why?
There are two environment variables needed, in order to force the usage of the bundled Wine's GStreamer (because the system one doesn't work, for some reason). Heroic sets them only if "Prefer system libraries" is unchecked:
- `GST_PLUGIN_SYSTEM_PATH_1_0`
- `LD_LIBRARY_PATH`

So, I try to set them manually to the same value, and... the sound still doesn't work?
After wasting too much time, I find out why: entering an FHS env sets some stuff in `LD_LIBRARY_PATH` (e.g. `/usr/lib`) as a *prefix*:, so while the paths were the same, the order wasn't. The system libraries had priority over the bundled ones. If I do some workaroundy stuff to have the correct order... the audio works!
Well, let's see how stuff is in Bottles:
```
env.concat("LD_LIBRARY_PATH", ld)
```
Bingo! I switch the order around:
```
env.add("LD_LIBRARY_PATH", ':'.join(ld) + os.environ.get("LD_LIBRARY_PATH", ''), override=True)
```
And... the audio doesn't work anyway. <Insert swear words here>
But it does work with `steam-run`. Even with system dependencies. The logs are completely different, it seems that without `steam-run`, Wine doesn't even attempt to load the bundled GStreamer libraries.
With `steam-run`, there are logs that say for example:
```
(wine:751): GStreamer-WARNING **: 21:22:05.847: Failed to load plugin '/usr/lib32/gstreamer-1.0/libgstximagesink.so': /usr/lib32/gstreamer-1.0/libgstximagesink.so: wrong ELF class: ELFCLASS64

(wine:751): GStreamer-WARNING **: 21:22:05.847: Failed to load plugin '/usr/lib32/gstreamer-1.0/libgstximagesrc.so': /usr/lib32/gstreamer-1.0/libgstximagesrc.so: wrong ELF class: ELFCLASS64

(wine:751): GStreamer-WARNING **: 21:22:05.847: Failed to load plugin '/usr/lib32/gstreamer-1.0/libgstxingmux.so': /usr/lib32/gstreamer-1.0/libgstxingmux.so: wrong ELF class: ELFCLASS64
```
Which I interpret as, it tries to load all the libraries, including the wrong ones (which fail), but also the right ones. These logs don't appear at all without `steam-run`.

Anyway, if you want to check the environment variables, here they are, maybe you'll see something that I don't:
- [bottlesEnvs.txt](https://github.com/NixOS/nixpkgs/files/10891725/bottlesEnvs.txt) (the one that doesn't work)
- [bottlesSteamEnvs.txt](https://github.com/NixOS/nixpkgs/files/10891724/bottlesSteamEnvs.txt)
- [heroicEnvs.txt](https://github.com/NixOS/nixpkgs/files/10891726/heroicEnvs.txt)

All tests made with Bottles' Wine-GE 7.37.

I also tried to add more libs to the FHS, obviously to no avail:
```
      acl
      attr
      bzip2
      dbus
      expat
      keyutils
      libcap
      openssl
      pciutils
      util-linux
```
