From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Tue, 27 Oct 2020 15:05:16 +0000
Message-ID: <101852.rc512771402@nixpkgs.nixlore.dev>
In-Reply-To: <101852.patch.b248510454fb@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev> <101852.patch.b248510454fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#discussion_r512771402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24191,6 +24191,10 @@ in
>  
>    wmctrl = callPackage ../tools/X11/wmctrl { };
>  
> +  wmderland = callPackage ../applications/window-managers/wmderland { };
> +
> +  wmderlandc = callPackage ../applications/window-managers/wmderland/ipc-client.nix {};

```suggestion
  wmderlandc = callPackage ../applications/window-managers/wmderlandc {};
```

The files don't share anything major so we should do this. This would also require to move and rename the nix file.

Also wmderlandc builds on darwin but wanderland not:

```
7 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x0C 0xD4 0x00 0x00 )
Undefined symbols for architecture x86_64:
  "_main", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/wmderland.dir/build.make:298: wmderland] Error 1
make[1]: *** [CMakeFiles/Makefile2:95: CMakeFiles/wmderland.dir/all] Error 2
make: *** [Makefile:149: all] Error 2
builder for '/nix/store/7vb1nh0gdjz2082zjsw10pcz94a5ykvn-wmderland-2020-07-17.drv' failed with exit code 2
error: build of '/nix/store/7vb1nh0gdjz2082zjsw10pcz94a5ykvn-wmderland-2020-07-17.drv' failed
```
