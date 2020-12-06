From: "jevankovich" <jevankovich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sd-image-*: Use F2FS instead of ext4 for root FS
Date: Sun, 06 Dec 2020 02:23:45 +0000
Message-ID: <106031.c739444811@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031#issuecomment-739444811
X-GitHub-Login: jevankovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something I missed before while testing the images. Partition resizing seems to be failing now. Not sure what would've caused it.

The error I'm getting is `Error: Device size is not sufficient for F2FS volume, more segment needed =4977`.

It seems to be coming from [here](https://github.com/jaegeuk/f2fs-tools/blob/c6d5ec2faa70bb0d5faf7ee502ef6f3fc4d3acaa/fsck/resize.c#L126), but I don't know enough about F2FS to say with confidence what's going on or how to fix it.
