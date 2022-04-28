From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: fix /dev/nvidia* devices minors
Date: Thu, 28 Apr 2022 16:43:45 +0000
Message-ID: <170695.c1112430983@nixpkgs.nixlore.dev>
In-Reply-To: <170695@nixpkgs.nixlore.dev>
References: <170695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170695#issuecomment-1112430983
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:

```
(env:nixos-configs) $ ls -l /dev/dri/ /dev/nvidia*
crw-rw-rw- 1 root root 195,   0 Apr 28 09:27 /dev/nvidia0
crw-rw-rw- 1 root root 195,   1 Apr 28 09:27 /dev/nvidia1
crw-rw-rw- 1 root root 195, 255 Apr 28 09:27 /dev/nvidiactl
crw-rw-rw- 1 root root 195, 254 Apr 28 09:27 /dev/nvidia-modeset
crw-rw-rw- 1 root root 239,   0 Apr 28 09:27 /dev/nvidia-uvm
crw-rw-rw- 1 root root 239,   0 Apr 28 09:27 /dev/nvidia-uvm-tools

/dev/dri/:
total 0
drwxr-xr-x  2 root root        120 Apr 28 09:27 by-path
crw-rw----+ 1 root video  226,   0 Apr 28 09:27 card0
crw-rw----+ 1 root video  226,   1 Apr 28 09:27 card1
crw-rw-rw-  1 root render 226, 128 Apr 28 09:27 renderD128
crw-rw-rw-  1 root render 226, 129 Apr 28 09:27 renderD129
```

After:

```
(env:nixos-configs) $ ls -l /dev/dri/ /dev/nvidia*
crw-rw-rw- 1 root root 195,   0 Apr 28 09:41 /dev/nvidia0
crw-rw-rw- 1 root root 195, 255 Apr 28 09:41 /dev/nvidiactl
crw-rw-rw- 1 root root 195, 254 Apr 28 09:41 /dev/nvidia-modeset
crw-rw-rw- 1 root root 239,   0 Apr 28 09:41 /dev/nvidia-uvm
crw-rw-rw- 1 root root 239,   1 Apr 28 09:41 /dev/nvidia-uvm-tools

/dev/dri/:
total 0
drwxr-xr-x  2 root root        120 Apr 28 09:41 by-path
crw-rw----+ 1 root video  226,   0 Apr 28 09:41 card0
crw-rw----+ 1 root video  226,   1 Apr 28 09:41 card1
crw-rw-rw-  1 root render 226, 128 Apr 28 09:41 renderD128
crw-rw-rw-  1 root render 226, 129 Apr 28 09:41 renderD129
```
