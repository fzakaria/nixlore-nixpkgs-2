From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ffmpeg-full` binaries do not run on x86-64 NixOS
Date: Tue, 24 May 2022 23:09:35 +0000
Message-ID: <174334.c1136518557@nixpkgs.nixlore.dev>
In-Reply-To: <174334@nixpkgs.nixlore.dev>
References: <174334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174334#issuecomment-1136518557
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me (also x86-64 nixos), I experience the following with nixpkgs checked out at https://github.com/NixOS/nixpkgs/commit/41cc1d5d9584103be4108c1815c350e07c807036

```
❯ nix shell .#ffmpeg

  ~srcs/nixpkgs   @41cc1d5d *9                                                                                                                                              19:03:42  
❯ realpath $(where ffmpeg)    
/nix/store/0arxhlwn1w8qfwx4d8i9rd9yh3jmhx4y-ffmpeg-4.4.1-bin/bin/ffmpeg
❯ ldd $(where ffmpeg) | rg 'libpthread'
        libpthread.so.0 => /nix/store/bvy2z17rzlvkx2sj7fy99ajm853yv898-glibc-2.34-210/lib/libpthread.so.0 (0x00007f17c87ea000)
❯ exit
❯ nix shell .\#ffmpeg-full

  ~srcs/nixpkgs   @41cc1d5d *9                                                                                                                                              19:04:17  
❯ realpath $(where ffmpeg)
/nix/store/qnf36n6013pmf5vpn6qkilaj4ccjd4g9-ffmpeg-full-4.4.1/bin/ffmpeg
❯ ldd $(where ffmpeg) | rg 'libpthread'
        libpthread.so.0 => /nix/store/bvy2z17rzlvkx2sj7fy99ajm853yv898-glibc-2.34-210/lib/libpthread.so.0 (0x00007ff3c03ae000)
❯ exit

```

I suspect you are getting `ffmpeg-full` from an older commit (likely your system's; Btw, I wish nix-info was somehow able to extract more information about users with flakes) and are experiencing this issue https://github.com/NixOS/nixpkgs/issues/170897.
