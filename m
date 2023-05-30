From: "DrRuhe" <DrRuhe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: gtoolkit
Date: Tue, 30 May 2023 23:21:38 +0000
Message-ID: <235084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235084
X-GitHub-Login: DrRuhe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

[Glamorous Toolkit](https://gtoolkit.com/) is the Moldable Development environment. It empowers you to make systems explainable through experiences tailored for each problem.

**Metadata**

* homepage URL:  https://gtoolkit.com/
* source URL: https://github.com/feenkcom/gtoolkit
* license: mit
* platforms: unix, linux, darwin

**Progress**
Things that need to be packaged:
- [x] The virtual machine. @akgrant43 did this in https://github.com/akgrant43/nixpkgs/blob/akg/pkgs/development/glamoroustoolkit/default.nix
- [ ] The dynamic libraries used via FFI calls from the Pharo/GT image. Again nothing special in principle, but packaging all of them looks like a lot of work.
- [ ] The image. It should be possible to build it from a minimal Pharo image, to which packages are added one by one from source code. But figuring out the details looks like... a lot of work again.


**Just run it locally**
This is my partially completed attempt at packaging this (this is hacky and for myself, so not up to nixpkgs standart). It runs, however it throws errors as it expects the files in the nix store under `${gtoolkit-src}` to be writable.

I am not exactly sure how to manage the dependency on such a modifiable image file. Possibly wrapping the binary in a script that initializes the image?

```nix
gtoolkit-src = pkgs.fetchzip {
        url = "https://dl.feenk.com/gt/GlamorousToolkit-Linux-x86_64-v0.8.2852.zip";
        sha256 = "sha256-truhPyMlHuoEllO2f3NUhN7QLgZAXOVQ+rWadV6c+hQ=";
        stripRoot=false;
    };

gtoolkit = pkgs.buildFHSUserEnv {
    name = "gtoolkit";
    targetPkgs = pkgs: (with pkgs; [
        gtk3
        glib
        xorg.libX11
        ]);
    multiPkgs = pkgs: (with pkgs; [
        gtk3
        glib
        ]);
    runScript = "${gtoolkit-src}/bin/GlamorousToolkit";
    };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235084
