From: "wagnerf42" <wagnerf42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy340 not working: using the wrong libGL.so file
Date: Tue, 27 Apr 2021 06:35:47 +0000
Message-ID: <120602.c827352012@nixpkgs.nixlore.dev>
In-Reply-To: <120602@nixpkgs.nixlore.dev>
References: <120602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120602#issuecomment-827352012
X-GitHub-Login: wagnerf42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, thanks a lot for your help.

i see that [libglvnd](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libglvnd/default.nix)
uses addOpenGLRunpath to change the rpath for its libGLX.so

i checked on my machine and this is indeed the case:

```
╭─wagnerf@trantor /run/opengl-driver/lib  
╰─➤  patchelf --print-rpath /nix/store/cavmwpp8zv4xn30qk8ih8fa1p0girjkg-libglvnd-1.3.2/lib/libGLX.so.0
/run/opengl-driver/lib:/nix/store/mmay6kj3ysakrs1h02j96sflxrzy5h3a-libX11-1.6.12/lib:/nix/store/l0nk1kaf9a3gmdw6qjxzfgidrlfx7yf4-libXext-1.3.4/lib:/nix/store/cavmwpp8zv4xn30qk8ih8fa1p0girjkg-libglvnd-1.3.2/lib:/nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib
```
that's good.

but i'm wondering what this rpath is used for.

running ldd on libglx i get:

```
╭─wagnerf@trantor /run/opengl-driver/lib  
╰─➤  ldd /nix/store/cavmwpp8zv4xn30qk8ih8fa1p0girjkg-libglvnd-1.3.2/lib/libGLX.so.0
        linux-vdso.so.1 (0x00007ffcb1bfa000)
        libX11.so.6 => /nix/store/mmay6kj3ysakrs1h02j96sflxrzy5h3a-libX11-1.6.12/lib/libX11.so.6 (0x00007fd434ba8000)
        libXext.so.6 => /nix/store/l0nk1kaf9a3gmdw6qjxzfgidrlfx7yf4-libXext-1.3.4/lib/libXext.so.6 (0x00007fd434b93000)
        libGLdispatch.so.0 => /nix/store/cavmwpp8zv4xn30qk8ih8fa1p0girjkg-libglvnd-1.3.2/lib/libGLdispatch.so.0 (0x00007fd434ada000)
        libdl.so.2 => /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libdl.so.2 (0x00007fd434ad5000)
        libpthread.so.0 => /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libpthread.so.0 (0x00007fd434ab4000)
        libc.so.6 => /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib/libc.so.6 (0x00007fd4348f3000)
        libxcb.so.1 => /nix/store/h4frpi02xqd18z6snzfgkssimmsxd4cy-libxcb-1.13.1/lib/libxcb.so.1 (0x00007fd4348c8000)
        /nix/store/0c7c96gikmzv87i7lv3vq5s1cmfjd6zf-glibc-2.31-74/lib64/ld-linux-x86-64.so.2 (0x00007fd434d22000)
        libXau.so.6 => /nix/store/36r136kb1x3gjzdm58kv6fr9ym2qd3cg-libXau-1.0.9/lib/libXau.so.6 (0x00007fd4348c3000)
        libXdmcp.so.6 => /nix/store/0a0zf3rrm9824h2j8hlpfmjgwfawd00n-libXdmcp-1.1.3/lib/libXdmcp.so.6 (0x00007fd4348bb000)
```

no one here is available in /run/opengl-driver

do you have anything there going back to /run/opengl-driver ?
