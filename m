From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libav: mark as insecure
Date: Thu, 04 Feb 2021 17:34:09 +0000
Message-ID: <111330.c773481742@nixpkgs.nixlore.dev>
In-Reply-To: <111330@nixpkgs.nixlore.dev>
References: <111330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330#issuecomment-773481742
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the notification about clickshare-csc1.  Sadly, clickshare won't build with ffmpeg: It needs `libswscale.so.2` which is not provided by any of the ffmpeg versions currently in nixpkgs.  I suspect it would need a much older ffmpeg version which we no longer package.  Sadly, there is no hope for an update of clickshare as the company no longer produces a linux version.

As long as libav_0_8 isn't removed from nixpkgs, it's probably best to leave clickshare as it is.  Users are warned about the situation and can decide themselves if they accept the risk of installing a vulnerable package.  I don't know of any other solution.
