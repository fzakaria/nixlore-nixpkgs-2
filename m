From: "tsjnachos117" <tsjnachos117@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please add AV1 (libdav1d?) in VLC
Date: Sat, 10 Sep 2022 03:29:05 +0000
Message-ID: <190621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190621
X-GitHub-Login: tsjnachos117
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~IDK if this is the right place to ask this, but please consider building VLC with an AV1 decoder, preferably libdav1d. At present, VLC works alright on non-AV1 video (and audio) files but a growing portion of my video library is AV1, so many videos are unplayable.~~

~~PS: I know that VLC can be build with a decoder, as the Flatpak version has one. (I'm not a fan of flatpak, though, as its restrictions makes me jump through a bunch of hoops to play files from certain locations, like a USB drive).~~

Edit: The AV1 decoder **IS** present and works great. It seems the \*actual\* a problem lies with the OpenGL video output, and happens regardless of which codec you use. (Tested with AV1, VP9, and MPEG-4 part 2.) I will use the bug reporting template:

### Describe the bug
OpenGL video output doesn't seem to work. VLC tries to play the video, but fails. It flickers for a few seconds, then just shows the VLC logo as if no file has been opened, with the audio playing just fine. Sometimes VLC will keep changing window sizes, making pausing more difficult.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Go into the preferences, set the video output to `OpenGL video output`.
2. Open any video

### Expected behavior
OpenGL-accelerated video playback.

### Additional context
I am running Ubuntu 22.04, and installed the nix package manager using [these instructions](https://christitus.com/nix-package-manager/). Also, I will attach a console log of VLC, in case something there helps.
[vlc-output.txt](https://github.com/NixOS/nixpkgs/files/9539815/vlc-output.txt)


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result. - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-47-generic, Ubuntu, 22.04.1 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(tyler): `"nixpkgs"`
 - nixpkgs: `/home/tyler/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190621
