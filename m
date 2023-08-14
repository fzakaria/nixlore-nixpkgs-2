From: "nadanke" <nadanke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpu-screen-recorder requires libcuda.so.1
Date: Mon, 14 Aug 2023 09:16:06 +0000
Message-ID: <249079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249079
X-GitHub-Login: nadanke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When installing and then trying to run gpu-screen-recorder like
`gpu-screen-recorder -w DP-1 -c mp4 -f 60 -o test.mkv`

I get: `/run/current-system/sw/bin/gpu-screen-recorder: error while loading shared libraries: libcuda.so.1: cannot open shared object file: No such file or directory`

On a AMD 7900 XTX, so no nvidia drivers or CUDA installed. When doing `services.xserver.videoDrivers = [ "nvidia" ];` the library is found, but no cuda device can be initialized.

This same command worked when used with the same hardware on Arch.

I noticed that the [nix file for the package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/gpu-screen-recorder/default.nix) does some stuff with a `libcuda.so` (no `.1`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249079
