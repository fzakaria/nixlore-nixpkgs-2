From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Vaapi video decode not working on nvidia beta drivers 525.53 works on 520 stable
Date: Wed, 30 Nov 2022 15:56:52 +0000
Message-ID: <203705.c1332385876@nixpkgs.nixlore.dev>
In-Reply-To: <203705@nixpkgs.nixlore.dev>
References: <203705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203705#issuecomment-1332385876
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to confirm did you restart your system after changing drivers? Because nvidia really doesn't like mismatched kernel and userspace components communicating and I am getting the same behavior when trying to use the `520` branch with my `515` branch kernel modules.
>
> For context performing `ltrace` while overriding the driver with `LD_LIBRARY_PATH` shows that it just quits during initialization, resulting in the lack of output you're observing:
>
> > [pid 4045714] vaInitialize(0x432fc0, 0x7ffd7398a508, 0x7ffd7398a510, 0x433320libva info: VA-API version 1.16.0
> > libva info: Trying to open /run/opengl-driver/lib/dri/nvidia_drv_video.so
> > <no return ...>

Yea I have restarted, currently running kernel 6.0.9 with ZFSunstable. I just tried on my arch installation to see if it is the nvidia driver playing funky or other packages that interact with it.

When installing 525.6 on arch and running vainfo it just states checking for wayland, checking for x11 and then stops
