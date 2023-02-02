From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.13.4.711 -> 5.13.5.431
Date: Thu, 02 Feb 2023 13:16:10 +0000
Message-ID: <211775.c1413731320@nixpkgs.nixlore.dev>
In-Reply-To: <211775@nixpkgs.nixlore.dev>
References: <211775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211775#issuecomment-1413731320
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, this update does *not* work for me on NixOS x86_64-linux: Zoom crashes on startup.

Unfortunately, the [release notes](https://support.zoom.us/hc/en-us/articles/205759689) from Zoom don't mention anything too useful.

Here's a heavily trimmed diff of `~/.zoom/logs/zoom_stdout_stderr.log` dropping things that seemed irrelevant:
```diff
2c2
< Zoom path is: /nix/store/0s8yl22aq8ylj058c90w48r4kjij5np2-zoom-5.13.4.711/opt/zoom
---
> Zoom path is: /nix/store/pv3nv64l0l78nqhqw1ddraca85slgrss-zoom-5.13.5.431/opt/zoom
4c4
< Start subprocess: /nix/store/0s8yl22aq8ylj058c90w48r4kjij5np2-zoom-5.13.4.711/opt/zoom/zoom sucessfully,  process pid: 5 
---
> Start subprocess: /nix/store/pv3nv64l0l78nqhqw1ddraca85slgrss-zoom-5.13.5.431/opt/zoom/zoom sucessfully,  process pid: 5 
47a48,53
> qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, xcb.
50c56
< zoom exited normally, exit code is 0 .
---
> zoom was exited due to a handled signal: 11 
```
NOTE: I run Zoom in a sandbox which may create issues.

For now I've reverted but it would be good to know if this affects anyone else.
