From: "timlinux" <timlinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: QGIS
Date: Thu, 10 Aug 2023 16:19:07 +0000
Message-ID: <248239.c1673530364@nixpkgs.nixlore.dev>
In-Reply-To: <248239@nixpkgs.nixlore.dev>
References: <248239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248239#issuecomment-1673530364
X-GitHub-Login: timlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some further analysis:

I went spelunking in /nix/store a little:


```
ls | grep qtbase-5
7m1px7m2zvidm7w3s93qjgvpkvdzwp8c-qtbase-5.15.9-dev
9j0acz9qqp1lygwif5jncpz8hsyfmylw-qtbase-5.15.9-bin
b085hafh1ph7alj1nnbzmz29znni4v5w-qtbase-5.15.9
d1wlnn97g744ypyi57i10hd9y2v7r2x4-qtbase-5.15.9.drv
dg22lkxp1jfcyw1i971zlydi87w837ad-qtbase-5.15.9-dev
dqc9m05g5z0jkj8f3yq168qcd5x772z1-qtbase-5.15.9.drv
fbyd6iqs912slzw47ng5xm3k5hg0v56g-qtbase-5.15.9.drv
kqghllpfj5kcfyns1aldl7lmcszvz8nz-qtbase-5.15.9-bin
ph7x48dvr0mkv5dvjmkip2rswsv8yq5r-qtbase-5.15.9.drv
w0rqvc39zhlv1b633zim1rwva0hbij85-qtbase-5.15.9
```
We can see that in the bin folders, if we dig down, we can find the platform plugins folder.


```
ls 9j0acz9qqp1lygwif5jncpz8hsyfmylw-qtbase-5.15.9-bin/lib/qt-5.15.9/plugins/platforms
libqeglfs.so  libqlinuxfb.so  libqminimal.so  libqminimalegl.so  libqoffscreen.so  libqvnc.so  libqxcb.so
```

📝 In the above listing we can see the libqoffscreen.so that is the heart of our troubles:

![image](https://github.com/NixOS/nixpkgs/assets/178003/9870a4d3-1e76-42a3-aade-15d38cd78ce4)

So next i will try to match which derivation is being used by our QGIS  build and understand what platform plugins are listed there.
