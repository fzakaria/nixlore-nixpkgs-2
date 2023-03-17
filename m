From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vaapi failure for amdgpu
Date: Fri, 17 Mar 2023 17:00:38 +0000
Message-ID: <221535.c1474133880@nixpkgs.nixlore.dev>
In-Reply-To: <221535@nixpkgs.nixlore.dev>
References: <221535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221535#issuecomment-1474133880
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jnsgruk 
I found [this post](https://bbs.archlinux.org/viewtopic.php?pid=2081197#p2081197) and they use same **libva** version as currently in master (2.17.1).

In addition, I found these lines suspicious in your very first logs:

```
libva info: VA-API version 1.16.0
..
radeonsi_drv_video.so has no function __vaDriverInit_1_0
```

First line should be reading: `libva info: VA-API version 1.17.0` on your system instead, because [this is would be the version](https://github.com/NixOS/nixpkgs/issues/221535#issuecomment-1473695809) which radeonsi_drv_video.so delivers.

Second line indicates **vainfo** failed to detect even level 0 ABI (version 1.0) and there are 1_0 ... 1_17 versions, if I understand it right.

For lack of whats going on here, let me ping **libva** maintainer for awareness. I hope this isn't taken as rude. @SuperSandro2000
