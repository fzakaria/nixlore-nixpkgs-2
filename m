From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] mesa: /run/opengl-driver in gbm-backend-paths
Date: Wed, 10 Nov 2021 23:12:39 +0000
Message-ID: <145319.c965827931@nixpkgs.nixlore.dev>
In-Reply-To: <145319@nixpkgs.nixlore.dev>
References: <145319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145319#issuecomment-965827931
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer that `driverLink` path resolves to `/run/opengl-driver` which is where the nvidia driver resides when it's the installed driver.

```
~
❯ ls -al /run/opengl-driver                                       
lrwxrwxrwx 1 root root 58 Nov  9 20:37 /run/opengl-driver -> /nix/store/6wsw4f53m4l54zldfkirxsm8jhd5x4y1-opengl-drivers

~
❯ ls -al /run/opengl-driver/                                  
total 18548
dr-xr-xr-x     2 root root       4096 Dec 31  1969 .
drwxrwxr-t 22386 root nixbld 18964480 Nov 10 15:09 ..
lrwxrwxrwx     1 root root         73 Dec 31  1969 bin -> /nix/store/x3rkkzqffhanl8hndqmigrqpyahym6a7-nvidia-x11-495.44-5.14.16/bin
lrwxrwxrwx     1 root root         73 Dec 31  1969 etc -> /nix/store/x3rkkzqffhanl8hndqmigrqpyahym6a7-nvidia-x11-495.44-5.14.16/etc
lrwxrwxrwx     1 root root         73 Dec 31  1969 lib -> /nix/store/x3rkkzqffhanl8hndqmigrqpyahym6a7-nvidia-x11-495.44-5.14.16/lib
lrwxrwxrwx     1 root root         75 Dec 31  1969 share -> /nix/store/x3rkkzqffhanl8hndqmigrqpyahym6a7-nvidia-x11-495.44-5.14.16/share

```
