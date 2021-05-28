From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium via ozone/wayland can not play videos
Date: Fri, 28 May 2021 16:49:44 +0000
Message-ID: <104885.c850544591@nixpkgs.nixlore.dev>
In-Reply-To: <104885@nixpkgs.nixlore.dev>
References: <104885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104885#issuecomment-850544591
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tried removing `--disable-gpu-memory-buffer-video-frames` again and surprisingly playing videos does work now on my laptop with an Intel GPU (and Mesa's `iris` driver). It also works when I explicitly specify `--enable-gpu-memory-buffer-video-frames` so this might be fixed now (at least for Intel users, I guess - and some other setups already worked before, like in the comment above).

I'm a bit surprised that it already works because I thought https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/10851 would fix it (while I'm still on Mesa 20.0.1).
Anyway, https://bugs.chromium.org/p/chromium/issues/detail?id=1095578 should be fixed now (Mesa issue: https://gitlab.freedesktop.org/mesa/mesa/-/issues/3119).
