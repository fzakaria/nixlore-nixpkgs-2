From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package Request: obs-vkcapture
Date: Sun, 10 Apr 2022 06:20:24 +0000
Message-ID: <168100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168100
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Vulkan/OpenGL plugin for OBS.

**Metadata**

* homepage URL: https://github.com/nowrep/obs-vkcapture
* source URL: https://github.com/nowrep/obs-vkcapture
* license: gpl2
* platforms: linux

@jb55 @MP2E  @V 

I quickly threw together this:

```nix
{ config, lib, pkgs, stdenv, fetchFromGitHub, vulkan-headers, ... }:
let info = lib.importJSON ./version.json;
in
  with pkgs;
  stdenv.mkDerivation {
    pname = "obs-vkcapture";
    name = "obs-vkcapture";
    src = fetchFromGitHub {inherit (info) owner repo rev sha256;};

    nativeBuildInputs = [ cmake gcc vulkan-headers libGL obs-studio vulkan-loader pkg-config];
  }
```


Edit: Took me a we while to get it working locally,

looks like upstream mentions some issues with 32bit games:

https://github.com/nowrep/obs-vkcapture/issues/36

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168100
