From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa: failed to load iris driver due to glibc
Date: Mon, 05 Jun 2023 22:13:15 +0000
Message-ID: <216361.c1577551386@nixpkgs.nixlore.dev>
In-Reply-To: <216361@nixpkgs.nixlore.dev>
References: <216361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216361#issuecomment-1577551386
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For other passers-by, I wanted an older version of a package from nixpkgs, so I had just that overridden. However it conflicted with the system/current mesa also.

```
libEGL warning: MESA-LOADER: failed to open radeonsi: /nix/store/hsk71z8admvgykn7vzjy11dfnar9f4r1-glibc-2.35-163/lib/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/jvj19d7vrlxdyfw8vw4ad4h9inwsp1wz-llvm-15.0.7-lib/lib/libLLVM-15.so) (search paths /run/opengl-driver/lib/dri, suffix _dri)
```

Based on @ppenguin 's suggestion above it was simply a matter of pinning the opengl version to the same source. Likely this will break the current opengl programs but it's easy enough for me to switch back. 
```
...
let oldpkgs = import /data/nixpkgs { };
...
environment.systemPackages = with pkgs; [ oldpkgs.oldthing ];
...
hardware.opengl = {
      package = oldpkgs.mesa.drivers;
...
```
