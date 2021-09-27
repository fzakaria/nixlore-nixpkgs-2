From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.lgi fails to find cairo
Date: Mon, 27 Sep 2021 08:09:37 +0000
Message-ID: <139159.c927632494@nixpkgs.nixlore.dev>
In-Reply-To: <139159@nixpkgs.nixlore.dev>
References: <139159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139159#issuecomment-927632494
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added cairo and gobject-introspection to  `buildInputs` and tried to use `wrapLuaPrograms` (I guess you meant the plural, with 's' ? ) like so:

```nix
            buildInputs = [
              pkgs.luaPackages.wrapLua
              pkgs.cairo
              pkgs.gobject-introspection
              lua-with-pkgs
            ];

            installPhase = ''
              install -Dm755 main.lua $out/bin/wallpaper-generator
              cp -r generators $out/bin/generators
              wrapLuaPrograms $out/bin/wallpaper-generator
            '';
```

This results in an error, it can't find `addToLuaPath`
```
✦ » nix run ".#" -- harmonograph -o harmonograph.png
warning: Git tree '/home/pinpox/code/github.com/pinpox/wallpaper-generator' is dirty
error: builder for '/nix/store/6xq1r96nyxb8q1a90smps7yhi5dm7v0c-wallpaper-generator-1.0.drv' failed with exit code 127;
       last 9 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/qs7g21xxgmh7ypcashihdnpk3i2cgsfg-source
       > source root is source
       > patching sources
       > configuring
       > no configure script, doing nothing
       > glibPreInstallPhase
       > installing
       > /nix/store/zb01f258cvr5zfwrkkqfqs27iyy35p9v-hook/nix-support/setup-hook: line 24: addToLuaPath: command not found
       For full logs, run 'nix log /nix/store/6xq1r96nyxb8q1a90smps7yhi5dm7v0c-wallpaper-generator-1.0.drv'.
```
Not sure if I'm using it wrong, couldn't any good examples for it. If you have he time, it would be great if you can help me debug this, I'm at a loss here. 

Even more puzzeling, the same flake works perfectly inside an isolated docker container with nix:

```
docker run --rm -it nixpkgs/nix-flakes bash -c "nix run "github:pinpox/wallpaper-generator" -- harmonograph"
```
Any ideas what the difference is?
