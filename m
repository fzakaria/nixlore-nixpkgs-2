From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpuppr: init at 0.9.0
Date: Mon, 22 May 2023 18:37:29 +0000
Message-ID: <229281.rc1200895331@nixpkgs.nixlore.dev>
In-Reply-To: <229281.rc1199170502@nixpkgs.nixlore.dev>
References: <229281@nixpkgs.nixlore.dev> <229281.rc1199170502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229281#discussion_r1200895331
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpuppr-bin/default.nix b/pkgs/applications/graphics/vpuppr-bin/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    cp vpuppr.pck $out/share/vpuppr/
> +    install -Dm555 vpuppr.x86_64 $out/share/vpuppr/vpuppr.x86_64
> +
> +    mkdir -p $out/bin
> +    ln -s $out/share/vpuppr/vpuppr.x86_64 $out/bin/vpuppr
> +
> +    wrapProgram $out/bin/vpuppr \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}"

To note, the error I'm getting:

```
Godot Engine v3.5.1.rc.custom_build.293c3844b - https://godotengine.org
WARNING: Error setting locale modifiers
     at: initialize (platform/x11/os_x11.cpp:166)
WARNING: XOpenIM failed
     at: initialize (platform/x11/os_x11.cpp:213)
WARNING: XCreateIC couldn't create xic
     at: initialize (platform/x11/os_x11.cpp:510)
OpenGL ES 3.0 Renderer: NVIDIA GeForce RTX 2080 SUPER/PCIe/SSE2
Async. shader compilation: OFF
WARNING: All audio drivers failed, falling back to the dummy driver.
     at: initialize (servers/audio_server.cpp:222)
libudev.so.1: cannot open shared object file: No such file or directory
```
