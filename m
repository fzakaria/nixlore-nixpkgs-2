From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pulseaudioFull: fix wrapGApp wrapping, fix vm tests
Date: Sun, 14 Aug 2022 16:48:24 +0000
Message-ID: <180976.c1214413523@nixpkgs.nixlore.dev>
In-Reply-To: <180976@nixpkgs.nixlore.dev>
References: <180976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180976#issuecomment-1214413523
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pulseaudioFull` from this PR has been running on my machine for several weeks now, I could not not encounter any issues.

And regarding the seemingly-duplicated binaries, that's not an issue as well, sorry about that. The call chain for `pulseaudio` for example is
`bin/pulseaudio` ==[is a binary wrapper for]==> `bin/.pulseaudio-wrapped` ==[is a symlink to]==> `.bin-unwrapped/pulseaudio`

I just fell victim to diff following the symlinks.

So for me this looks pretty good and I encourage you to convert this to a proper PR and go through with this.
