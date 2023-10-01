From: "MarSoft" <MarSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: stl-thumb
Date: Sun, 01 Oct 2023 12:49:34 +0000
Message-ID: <233835.c1742071337@nixpkgs.nixlore.dev>
In-Reply-To: <233835@nixpkgs.nixlore.dev>
References: <233835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233835#issuecomment-1742071337
X-GitHub-Login: MarSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actual error is not `Creating EventLoop multiple times is not supported.` but above: `Failed to initialize any backend! Wayland status: NoWaylandLib X11 status: LibraryOpenError(OpenError { kind: Library, detail: "opening library failed (libX11.so.6: cannot open shared ob
ject file: No such file or directory); opening library failed (libX11.so: cannot open shared object file: No such file or directory)" })`

stl-thumb tries to load X11/Wayland bindings dynamically. (And it does so even despite the job is to just convert one file to another.) On NixOS, it cannot find the libraries.
I used the solution from `mc` filemanager in nixpkgs: patch the binary to make it explicitly require the required libraries. And it worked for me!
Here is the piece you should insert to `stl-thumb` derivation for it to work:

```
    # libs are loaded dynamically; make make sure we'll find them
    postFixup = with pkgs; '' 
      patchelf \ 
        --add-needed ${xorg.libX11}/lib/libX11.so \ 
        --add-needed ${wayland}/lib/libwayland-client.so \ 
        --add-needed ${libGL}/lib/libEGL.so \ 
        $out/bin/stl-thumb 
    '';
```

NOTICE: we should likely make some of the lines conditional to make X11/Wayland support configurable. For now we will depend on both X11 and Wayland which is not good.
