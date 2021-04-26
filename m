From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amarok: use ffmpeg instead of ffmpeg_3
Date: Mon, 26 Apr 2021 21:02:00 +0000
Message-ID: <120657.c827144581@nixpkgs.nixlore.dev>
In-Reply-To: <120657@nixpkgs.nixlore.dev>
References: <120657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120657#issuecomment-827144581
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [the Amarok README](https://github.com/KDE/amarok/blob/master/README), ffmpeg is only used for MusicBrainz-based audio fingerprint tag lookup and for transcoding. The former feature also requires LibOFA, which doesn't seem to be in the inputs of our expression, so I guess our build doesn't support that feature. So then what needs to be tested is only the transcoding functionality, but I'm not sure how to actually do that - I tried poking around the interface a bit but couldn't figure it out immediately (I'm not really an Amarok user).

The README also says that any version of ffmpeg newer than 0.7.0 should work, though, so we're probably fine to just merge this. Looking at the git history of our expression, the only reason we're using `ffmpeg_3` instead of `ffmpeg` is that when `ffmpeg` was upgraded to version 4 in nixpkgs, existing usages of `ffmpeg` were blanket-replaced with `ffmpeg_3` to ensure no breakage.
