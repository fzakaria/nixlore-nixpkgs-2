From: "trinitronx" <trinitronx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi failure for amdgpu
Date: Wed, 07 Jun 2023 00:39:58 +0000
Message-ID: <221535.c1579657981@nixpkgs.nixlore.dev>
In-Reply-To: <221535@nixpkgs.nixlore.dev>
References: <221535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221535#issuecomment-1579657981
X-GitHub-Login: trinitronx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future people searching this error message:
```bash
$ vainfo 
Trying display: wayland
Trying display: x11
libva error: /usr/lib/dri/radeonsi_drv_video.so has no function __vaDriverInit_1_0
vaInitialize failed with error code -1 (unknown libva error),exit
```
I encountered this while testing VA-API on Manjaro (both cinnamon & wayland + sway) desktops.  The root cause was that versions of `libva-mesa-driver` package was mismatched against a different libraries and packages which needed the `__vaDriverInit_*` symbol (function call).  That symbol name is versioned, so any dependencies calling into that library file expect that symbol to exist including the version number suffix.

The fix was to upgrade all packages to versions which were compiled and linked together as a versioned set.  In my case, there were libraries from various Community repos mixed with the `base` & `extras`, and packages had been installed piecemeal rather than running a full upgrade.  On ArchLinux / Manjaro, this meant to run `sudo pacman -Su` after installing the [mesa-nonfree / nonfree.eu][1] package repo.

To see all defined `__vaDriverInit_*` symbols installed on the system under `/usr/lib`, I used:
```bash
find /usr/lib -iname '*.socket' -prune -o -iname '*.so*' -print0  | xargs -0 -I{} -n1 bash -c 'nm -AgDC {};' | grep vaDriverInit
```
  Sidenotes & Questions:
    &nbsp;&nbsp;&nbsp;&nbsp**What is `__vaDriverInit_1_0` & Why is it missing?**

    &nbsp;&nbsp;&nbsp;&nbsp**Why are codecs so difficult to install & fragile on Linux?**
 (*click to expand*)
## What is `__vaDriverInit_1_0` / `__vaDriverInit_*`?

On the distributions tested, that symbol is provided by `/usr/lib/dri/*_drv_video.so` libraries.  As stated in the [mailing list thread][2]:

> the `_video.so` files are the vaapi ones.

 There has been a [change in the Mesa (`>= 22.2` upstream codec build options][3], and Distro packaging ([Fedora][4], [Manjaro][5], [Ubuntu][6], probably others) of these.  Due to this, users may notice certain codecs appear to be not supported as they used to be on the same hardware.  This may lead others into the situation of installing other versions of mesa drivers on their systems, leading to the mixed library versioning configuration mentioned by @cx405.  In short, it boils down to software patents, hardware IP, and codec licensing.  The larger distros don't want to open themselves up to legal liability.

    Further Questions:
      **Why are these codecs so difficult to install?**
      **It worked before, but now it doesn't... what gives?**
      **What's all this nonsense about legal concerns? I purchased the hardware advertised to support these codecs, and with the expectation it doing so on any OS!** (*click to expand*)
&nbsp;

Someone on the [Fedora Mailing List][2] explained it as follows:

> Think of it like a jigsaw puzzle, where the person who places the last
piece in the puzzle pays the license. But then stop thinking of it
like that and just assume it's a lot vaguer and way more legally
involved than that.

"I am not a lawyer", but it seems to be related to the Textualism interpretation of copyright laws by patent trolls and those with other greed-seeking behavior w.r.t. who implements the "last puzzle piece" of the codec-enabling pipeline assuming liability.  This stands in opposition to the original spirit of the law & interpretation given the Zeitgeist or circumstances at the time they were written & passed.

> Isn't it Ironic that the "_you touched it last_" arguments common among children on the playground have evolved into another form amongst adults through a complex set of technology, patent laws, and the socially constructed value-measurement system of _currency_? 😏

Also **_very ironically_**, the original intent behind copyright and patent laws was to encourage innovation by granting original inventors a grace period of legally protected time to recoup their investment in creating such technologies.  Due to the nature of the "societal game" of competitive capitalism, those original inventors could have been left at a loss and out-competed by other copycats who didn't have to invest the same amount of time, money, and effort into producing the invention at the start.  After some grace period, the patent would expire and it was _**originally intended that they be released into the public domain**_ for all to benefit from, create derivative works, and increase the collection of public commons for the common good of society.  However, over many years the law and human behaviors driven by cognitive biases such as loss aversion bias, and patent law now have the opposite 180° effect: **_Stifling innovation instead!_** All thanks to a long evolution of greed-seeking behavior, cognitive biases, and well-funded corporations funding lobbyists to influence lawmakers.

> **_"This is why we cannot have nice things"... 🫰🧌🫰 💰🤑💰_**

For more on this topic, watch Part 3 of the excellent independent mini-docuseries called "[Everything Is a Remix Part 3: Innovation and Creation][7]" (which also _ironically_ itself was being attacked by patent trolls! 🙄😒).  The full series can be found at: https://www.everythingisaremix.info (And [Internet Archive][8] for anything that's being contested by the copyright trolls).

[1]: https://nonfree.eu
[2]: https://lists.fedoraproject.org/archives/list/devel@lists.fedoraproject.org/thread/PYUYUCM3RGTTN4Q3QZIB4VUQFI77GE5X/
[3]: https://www.phoronix.com/news/Mesa-Optional-Video-Codecs
[4]: https://src.fedoraproject.org/rpms/mesa/c/94ef544b3f2125912dfbff4c6ef373fe49806b52?branch=rawhide
[5]: https://forum.manjaro.org/t/stable-update-2022-12-06-kernels-mesa-plasma-cinnamon-nvidia-libreoffice-pipewire-virtualbox/128453
[6]: https://bugs.launchpad.net/ubuntu/+source/mesa/+bug/1989830/comments/2
[7]: https://www.youtube.com/watch?v=wq5D43qAsVg
[8]: https://web.archive.org/web/20230225212456/https://www.everythingisaremix.info/
