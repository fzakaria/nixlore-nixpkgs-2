From: "0x241F31" <0x241F31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] xmrig-cuda: init at 6.17.0; add CUDA options to xmrig
Date: Fri, 07 Apr 2023 14:49:32 +0000
Message-ID: <224848.c1500356402@nixpkgs.nixlore.dev>
In-Reply-To: <224848@nixpkgs.nixlore.dev>
References: <224848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224848#issuecomment-1500356402
X-GitHub-Login: 0x241F31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ❯ patchelf --print-rpath result/lib/libnvrtc.so
> /run/opengl-driver/lib:
> ❯ patchelf --print-needed result/lib/libnvrtc.so
> libpthread.so.0
> librt.so.1
> libdl.so.2
> libm.so.6
> libc.so.6
> ld-linux-x86-64.so.2
> ```
> 
> I would now guess that `libnvrtc.so` dynamically loads `libnvrtc-builtins.so` via `dlopen()`, and fails because its runpath doesn't tell to check its own location. In that case, we could try: [SomeoneSerge@f55d2a1](https://github.com/SomeoneSerge/nixpkgs/commit/f55d2a112dc33855bad42980bf93d684505cbe6d)
> 
> Not sure if this could be dangerous, it's strictly more than just extending Runpath, but we can run tests later. Or we can be less lazy and extend the Runpath without touching DT_NEEDED

ggwp, https://github.com/SomeoneSerge/nixpkgs/commit/f55d2a112dc33855bad42980bf93d684505cbe6d works. Probably open separate PR for this change?
