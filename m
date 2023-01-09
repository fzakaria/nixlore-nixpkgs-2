From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mlt glaxnimate missing from Kdenlive
Date: Mon, 09 Jan 2023 18:33:23 +0000
Message-ID: <209923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209923
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When starting KDEnlive from a fresh install/user, a warning is printed:

![image](https://user-images.githubusercontent.com/2164118/211380665-4985ba84-5aca-44bf-b90c-0da52e9a1e5b.png)

saying that `mediainfo` is missing (so technical info regarding video can't be displayed), and the `Missing MLT module: glaxnimate` needed for Lottie animation (vectorial animations).

Note that that you can still ignore the error, the message being displayed only the first time Kdenlive starts. It can be seen again by going into `Settings / Run config wizzard`

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ mkdir /tmp/home # or go to «Settings / Run config wizzard»
$ export HOME=/tmp/home
$ nix run github:NixOs/nixpkgs/0c9aadc8eff6daaa5149d2df9e6c49baaf44161c#kdenlive
```
Note that glaxnimate is packaged into nixpkgs since today https://github.com/NixOS/nixpkgs/issues/208707 and the issue was initially reported here https://discourse.nixos.org/t/kdenlive-missing-mlt-module-glaxnimate/24486/4

### Possible fix

The error on mediainfo can easily be fixed by installing `mediainfo`. No idea how to solve glaxnimate, installing glaxnimate is not enough… however after installing glaxnimate the tool appears in Settings / Settings KDEnlive / Environment / Default app / Animation editing`:

![image](https://user-images.githubusercontent.com/2164118/211384479-34b0bf3a-1f66-4e34-91d3-94a6184c5325.png)

Note however that in the previous tab `MLT environment` you can see the path to MLT `profile` folder, contained in:
```
$ ls /nix/store/parkimd4avly3ahwsyy869yba9pibp1k-mlt-7.0.1/share/mlt-7/
avformat  core  decklink  frei0r  jackrack  kdenlive  metaschema.yaml  movit  normalize  oldfilm  plus  plusgpl  presets  profiles  qt  resample  rtaudio  sdl  sox  vid.stab  vorbis  xml
```
### Notify maintainers

@turion

### Related

https://forums.opensuse.org/t/ontbrekende-mlt-module-glaxnimate-vereist-om-lottie-animaties-te-maken/153692/10
the code
https://github.com/KDE/kdenlive/blob/master/src/dialogs/wizard.cpp#L345

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209923
