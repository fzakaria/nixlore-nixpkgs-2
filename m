From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Fri, 29 Sep 2023 15:15:40 +0000
Message-ID: <237978.c1741053813@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1741053813
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this hasn't been mentioned yet, I don't think:
* https://github.com/microsoft/vscode/issues/190437

Running `code -w --verbose` I got a ton of these (with GLSL shader source code before them):
```
Errors:
link failed but did not provide an info log
[121792:0929/175112.100463:WARNING:angle_platform_impl.cc(48)] ProgramGL.cpp:989 (checkLinkStatus): Program link or binary loading failed with no info log.
[121792:0929/175112.100551:ERROR:shared_context_state.cc(81)] Skia shader compilation error
```
All of these went away with `rm -r ~/.config/Code/GPUCache` - but it still crashes!

`--disable-gpu` used to fix crashes for me, but now I'm not sure they were the same as everyone else, and now (that I removed the `GPUCache`) ~~not even that seems to help with avoiding the startup crash.~~

Actually, did more testing, and it's just inconsistent, guessing multiple crash causes, some of them unpredictable? They have to be connected to Wayland, don't think I crashed VSCode even once in X11 mode.

(and I've always had `"window.titleBarStyle": "custom"`, so it's at least not that)
