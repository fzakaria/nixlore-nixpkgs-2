From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mindustry fails to start
Date: Tue, 19 Jan 2021 11:13:36 +0000
Message-ID: <109798.c762775199@nixpkgs.nixlore.dev>
In-Reply-To: <109798@nixpkgs.nixlore.dev>
References: <109798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109798#issuecomment-762775199
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# doesn't work
nix-shell --pure -p mindustry -I nixpkgs=channel:nixos-unstable

# works
nix-shell --pure -p mindustry glew -I nixpkgs=channel:nixos-unstable

# now this works as well
nix-shell --pure -p mindustry -I nixpkgs=channel:nixos-unstable

# attempt to clean up all state:
rm -rf /tmp/arc
rm -rf *.so # in case libsd-arc64.so was stored in the working directory

# try again; but how does it still work?!
nix-shell --pure -p mindustry -I nixpkgs=channel:nixos-unstable
```

Also this is not right:

```
[pbb@regolith:~]$ patchelf --print-rpath /tmp/arc/61af5066/libsdl-arc64.so | tr ":" "\n"
/nix/store/lszjxgkxx0j74k2w8s5knma8q5s22gk4-mindustry-122.1/lib64
/nix/store/lszjxgkxx0j74k2w8s5knma8q5s22gk4-mindustry-122.1/lib
/nix/store/vbr3p4y2azrgwq2s7h2hbip8x06w50z5-glibc-2.32-24/lib
/nix/store/xsqxamd86mh21dk0b775acaqgdijgf6p-gcc-10.2.0-lib/lib

[pbb@regolith:~]$
```
