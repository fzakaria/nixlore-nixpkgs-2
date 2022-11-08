From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: reinit at 6.1.0-beta.1
Date: Tue, 08 Nov 2022 12:10:27 +0000
Message-ID: <199592.c1307109562@nixpkgs.nixlore.dev>
In-Reply-To: <199592@nixpkgs.nixlore.dev>
References: <199592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199592#issuecomment-1307109562
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is totally doable, there are roughly a dozen places that the two files differ, and when I tried it, I came away with one derivation that was quite tricky to grok. that said, I am happy to make that happen if it is preferred, see the following diff for more context:
```diff
11,12c11,12
<   pname = "signal-desktop-beta";
<   version = "5.63.0-beta.6"; # Please backport all updates to the stable channel.
---
>   pname = "signal-desktop";
>   version = "5.63.0"; # Please backport all updates to the stable channel.
16c16
<   # $ grep -a "^{\"buildExpiration" "${signal-desktop}/lib/Signal Beta/resources/app.asar"
---
>   # $ grep -a "^{\"buildExpiration" "${signal-desktop}/lib/Signal/resources/app.asar"
21,22c21,22
<     url = "https://updates.signal.org/desktop/apt/pool/main/s/signal-desktop-beta/signal-desktop-beta_${version}_amd64.deb";
<     sha256 = "sha256-BEm6N5fNdgYEvXWQM5pU57XOiClcjLhGW8AXhvaSV8Q=";
---
>     url = "https://updates.signal.org/desktop/apt/pool/main/s/signal-desktop/signal-desktop_${version}_amd64.deb";
>     sha256 = "sha256-f8gQUnmI/VU0FteoMVY0k0RK1R7Ho7JRx+WoMhKki4s=";
91c91
<     mv "opt/Signal Beta" "$out/lib/Signal Beta"
---
>     mv opt/Signal $out/lib/Signal
100c100
<     ln -s "$out/lib/Signal Beta/signal-desktop-beta" "$out/bin/signal-desktop-beta"
---
>     ln -s $out/lib/Signal/signal-desktop $out/bin/signal-desktop
103c103
<     ln -s libGLESv2.so "$out/lib/Signal Beta/libGLESv2.so.2"
---
>     ln -s libGLESv2.so $out/lib/Signal/libGLESv2.so.2
116,117c116,117
<     substituteInPlace $out/share/applications/signal-desktop-beta.desktop \
<       --replace "/opt/Signal Beta/signal-desktop-beta" $out/bin/signal-desktop-beta
---
>     substituteInPlace $out/share/applications/signal-desktop.desktop \
>       --replace /opt/Signal/signal-desktop $out/bin/signal-desktop
119,120c119,120
<     autoPatchelf --no-recurse -- "$out/lib/Signal Beta/"
<     patchelf --add-needed ${libpulseaudio}/lib/libpulse.so "$out/lib/Signal Beta/resources/app.asar.unpacked/node_modules/ringrtc/build/linux/libringrtc-x64.node"
---
>     autoPatchelf --no-recurse -- $out/lib/Signal/
>     patchelf --add-needed ${libpulseaudio}/lib/libpulse.so $out/lib/Signal/resources/app.asar.unpacked/node_modules/ringrtc/build/linux/libringrtc-x64.node
```
