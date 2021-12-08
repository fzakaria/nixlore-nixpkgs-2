From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opera: 76.0.4017.94 -> 82.0.4227.23
Date: Wed, 08 Dec 2021 21:40:17 +0000
Message-ID: <149686.c989218102@nixpkgs.nixlore.dev>
In-Reply-To: <149686@nixpkgs.nixlore.dev>
References: <149686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149686#issuecomment-989218102
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got sucked in.

If somebody else wants to take a look there appear to be (at least) three issues:
1. Opera cannot find `libgtk-3.so.0` or `libgtk-4.so.1`. This can be fixed by adding `gtk3` and `gtk4` as runtime dependencies
2. Opera cannot find its own `libGLESv2.so`. Fixed by removing the `mv $out/lib/*/opera/*.so $out/lib/` line in `installPhase`
3. Opera now crashes with
```
Crashing due to FD ownership violation:
[1161367:1161367:1208/213856.684818:ERROR:sandbox_linux.cc(376)] InitializeSandbox() called with multiple threads in process gpu-process.
```
This is as far as I have got. A cursory google suggests this may be wayland-related.
