From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add support for libsrt
Date: Sun, 25 Apr 2021 20:38:25 +0000
Message-ID: <120577.c826386489@nixpkgs.nixlore.dev>
In-Reply-To: <120577@nixpkgs.nixlore.dev>
References: <120577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120577#issuecomment-826386489
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested the closure size differences. Using `ffmpeg-full` in packages that require srt is not acceptable, since it increases the closure size by 272.2MB.

Adding srt to the base ffmpeg increases the size by 5.7MiB.

# ffmpeg with my srt addition
#### Before
```
[matthew@swordfish:~/tmp]$ nix path-info -Sh github:nixos/nixpkgs/1fe6ed37fd9beb92afe90671c0c2a662a03463dd#ffmpeg
/nix/store/dcb6j2jd7fpr9vd11nmidv5yjl21h77r-ffmpeg-4.3.2-bin	255.1M
```
#### After
```
[matthew@swordfish:~/tmp]$ nix path-info -Sh github:matthewcroughan/nixpkgs/ffmpeg-srt#ffmpeg
/nix/store/cvljwgvd7571m54xz1j550yq8z9hp7px-ffmpeg-4.3.2-bin	260.8M
```
# Effects on applications using ffmpeg
#### Before my changes
```
[matthew@swordfish:~/tmp]$ nix path-info -Sh github:nixos/nixpkgs/1fe6ed37fd9beb92afe90671c0c2a662a03463dd#obs-studio
/nix/store/l8z21nyi79jbx39313ibi6bv66xmrsyz-obs-studio-26.1.2	968.6M

[matthew@swordfish:~/tmp]$ nix path-info -Sh github:nixos/nixpkgs/1fe6ed37fd9beb92afe90671c0c2a662a03463dd#mpv-unwrapped
/nix/store/3q76b14j0w5ra8kq836z0a04c9p6z9k0-mpv-0.33.1	359.8M
```
#### Changing base ffmpeg to include srt
```
[matthew@swordfish:~/tmp]$ nix path-info -Sh github:matthewcroughan/nixpkgs/ffmpeg-srt#obs-studio
/nix/store/z7cfv67jhkc744174vf5q7dfrzdxk5sr-obs-studio-26.1.2	974.3M

[matthew@swordfish:~/tmp]$ nix path-info -Sh github:matthewcroughan/nixpkgs/ffmpeg-srt#mpv-unwrapped
/nix/store/72gx83d8wc05nyhyvay41sn6bkha9wzk-mpv-0.33.1	365.5M
```
#### Using ffmpeg-full in the input of `obs-studio` and `mpv` instead
```

[matthew@swordfish:~/tmp]$ nix path-info -Sh github:matthewcroughan/nixpkgs/ffmpeg-full-closure-test#obs-studio
/nix/store/v1pp1adwyznl68ywgzhyc5r7zi22nd97-obs-studio-26.1.2	  1.2G

[matthew@swordfish:~/tmp]$ nix path-info -Sh github:matthewcroughan/nixpkgs/ffmpeg-full-closure-test#mpv-unwrapped
/nix/store/8nj6ghq0pkacm8l0lq4215csy1q3pxza-mpv-0.33.1	637.8M
```

## Reproduce this test

1. Build the packages
```sh
# ffmpeg with libsrt
# Before
nix build github:nixos/nixpkgs/1fe6ed37fd9beb92afe90671c0c2a662a03463dd#ffmpeg
# After
nix build github:matthewcroughan/nixpkgs/ffmpeg-srt#ffmpeg

# Applications using ffmpeg
# No changes
nix build github:nixos/nixpkgs/1fe6ed37fd9beb92afe90671c0c2a662a03463dd#obs-studio
nix build github:nixos/nixpkgs/1fe6ed37fd9beb92afe90671c0c2a662a03463dd#mpv-unwrapped
# Changes to base ffmpeg
nix build github:matthewcroughan/nixpkgs/ffmpeg-srt#obs-studio
nix build github:matthewcroughan/nixpkgs/ffmpeg-srt#mpv-unwrapped
# Using ffmpeg-full instead of changing base ffmpeg
nix build github:matthewcroughan/nixpkgs/ffmpeg-full-closure-test#obs-studio
nix build github:matthewcroughan/nixpkgs/ffmpeg-full-closure-test#mpv-unwrapped
```

2. Run `nix path-info -Sh` for each
```
nix path-info -Sh github:nixos/nixpkgs/1fe6ed37fd9beb92afe90671c0c2a662a03463dd#ffmpeg
nix path-info -Sh github:matthewcroughan/nixpkgs/ffmpeg-srt#ffmpeg
nix path-info -Sh github:nixos/nixpkgs/1fe6ed37fd9beb92afe90671c0c2a662a03463dd#obs-studio
nix path-info -Sh github:nixos/nixpkgs/1fe6ed37fd9beb92afe90671c0c2a662a03463dd#mpv-unwrapped
nix path-info -Sh github:matthewcroughan/nixpkgs/ffmpeg-srt#obs-studio
nix path-info -Sh github:matthewcroughan/nixpkgs/ffmpeg-srt#mpv-unwrapped
nix path-info -Sh github:matthewcroughan/nixpkgs/ffmpeg-full-closure-test#obs-studio
nix path-info -Sh github:matthewcroughan/nixpkgs/ffmpeg-full-closure-test#mpv-unwrapped
```
