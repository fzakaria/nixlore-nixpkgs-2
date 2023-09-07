From: "DrPyser" <DrPyser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox read-only filesystem error
Date: Thu, 07 Sep 2023 01:48:23 +0000
Message-ID: <253756.c1709345331@nixpkgs.nixlore.dev>
In-Reply-To: <253756@nixpkgs.nixlore.dev>
References: <253756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253756#issuecomment-1709345331
X-GitHub-Login: DrPyser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `--root` option I don't get those errors and I can enter the containers, but I get flaky behavior on the first runs of the command:
```
 ❯ .nix-profile/bin/distrobox create -r --volume /tmp/.X11-unix:/tmp/.X11-unix --image quay.io/toolbx-images/archlinux-toolbox
Image quay.io/toolbx-images/archlinux-toolbox not found.
Do you want to pull the image now? [Y/n]: Y
Using default tag: latest
latest: Pulling from toolbx-images/archlinux-toolbox
7db0a613b381: Pull complete
0549be721c1e: Pull complete
f290565f6df2: Pull complete
935179f20949: Pull complete
2ae6caf89940: Pull complete
229389866c44: Pull complete
42444ba2ffcc: Pull complete
Digest: sha256:ba6d213de74d6573a70de0a74eb35ec65c3ee979a3c82c96bea775a3121dc9fe
Status: Downloaded newer image for quay.io/toolbx-images/archlinux-toolbox:latest
quay.io/toolbx-images/archlinux-toolbox:latest
Creating 'archlinux-toolbox' using image quay.io/toolbx-images/archlinux-toolbox         [ OK ]
Distrobox 'archlinux-toolbox' successfully created.
To enter, run:

distrobox enter --root archlinux-toolbox

❯ distrobox enter --root archlinux-toolbox
Container archlinux-toolbox is not running.
Starting container archlinux-toolbox
run this command to follow along:

 sudo docker logs -f archlinux-toolbox

 Starting container...                          ⏎

drpyser@drpyser-thinkpad[10.0.0.48] in flow.py  main 「𝚫 ✔ 📁 」
❌1 ❯ distrobox enter --root archlinux-toolbox
unable to find user drpyser: no matching entries in passwd file
126 ❯ distrobox enter --root archlinux-toolbox
Welcome to fish, the friendly interactive shell
Type help for instructions on how to use fish
drpyser@archlinux-toolbox ~/p/c/flow.py (main)>
```
So it takes some time/a few tries. But I can't still start X11 app from the container.
