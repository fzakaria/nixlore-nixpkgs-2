From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: fix /dev/nvidia* devices minors
Date: Thu, 28 Apr 2022 20:47:32 +0000
Message-ID: <170695.c1112640348@nixpkgs.nixlore.dev>
In-Reply-To: <170695@nixpkgs.nixlore.dev>
References: <170695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170695#issuecomment-1112640348
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness tests on my own system (Dell XPS 15 9570, Intel+NVidia):

Before (right after boot, without calling any NVidia user-space programs under root):
```
crw-rw-rw- 1 root root 195, 254 Apr 28 23:36 /dev/nvidia-modeset
crw-rw-rw- 1 root root 238,   0 Apr 28 23:36 /dev/nvidia-uvm
crw-rw-rw- 1 root root 238,   0 Apr 28 23:36 /dev/nvidia-uvm-tools
crw-rw-rw- 1 root root 195,   1 Apr 28 23:36 /dev/nvidia1
crw-rw-rw- 1 root root 195, 255 Apr 28 23:36 /dev/nvidiactl
```
PRIME GPU offloading is not working.

After:
```
crw-rw-rw- 1 root root 195, 254 Apr 28 23:40 /dev/nvidia-modeset
crw-rw-rw- 1 root root 238,   0 Apr 28 23:40 /dev/nvidia-uvm
crw-rw-rw- 1 root root 238,   1 Apr 28 23:40 /dev/nvidia-uvm-tools
crw-rw-rw- 1 root root 195,   0 Apr 28 23:40 /dev/nvidia0
crw-rw-rw- 1 root root 195, 255 Apr 28 23:40 /dev/nvidiactl
```
PRIME GPU offloading is working.

Also I've checked this udev rules onto system with three NVidia GPUs, they work fine.
