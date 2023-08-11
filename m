From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam hangs on startup, potentially because of Mesa 23.1.4
Date: Fri, 11 Aug 2023 23:17:51 +0000
Message-ID: <248439.c1675509492@nixpkgs.nixlore.dev>
In-Reply-To: <248439@nixpkgs.nixlore.dev>
References: <248439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248439#issuecomment-1675509492
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are now a handful of upstream issues for what seems to be this same problem:

* https://github.com/ValveSoftware/steam-for-linux/issues/9976
* https://github.com/ValveSoftware/steam-for-linux/issues/9977
* https://github.com/ValveSoftware/steam-for-linux/issues/9978

https://github.com/ValveSoftware/steam-for-linux/issues/9977 is particularly interesting because it lines up with the mention of llvmpipe in the above `dmesg` output I just encountered. In fact:

```
$ nix shell nixpkgs#mesa-demos -c glxinfo | rg '(OpenGL version string:|Device:)'
    Device: llvmpipe (LLVM 15.0.7, 256 bits) (0xffffffff)
OpenGL version string: 4.5 (Compatibility Profile) Mesa 23.1.4
$ nix shell nixpkgs#pkgsi686Linux.mesa-demos -c glxinfo | rg '(OpenGL version string:|Device:)'
    Device: llvmpipe (LLVM 15.0.7, 256 bits) (0xffffffff)
OpenGL version string: 4.5 (Compatibility Profile) Mesa 23.1.4
```

This does not look right.
