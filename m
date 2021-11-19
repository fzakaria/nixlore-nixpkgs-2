From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: YouTube tab crashes in recent Firefox (nixpkgs build only)
Date: Fri, 19 Nov 2021 14:30:55 +0000
Message-ID: <146382.c974121231@nixpkgs.nixlore.dev>
In-Reply-To: <146382@nixpkgs.nixlore.dev>
References: <146382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146382#issuecomment-974121231
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created a upstream bug 3 days ago, including stack backtrace with symbols.
https://bugzilla.mozilla.org/show_bug.cgi?id=1741454

The crash function is `ExpandColorMap` in `firefox-94.0.1/media/libwebp/src/dec/vp8l_dec.c:1283`.
Disabling webp (`image.webp.enabled`) can mitigate but it of course quite hurt. :disappointed: 

If anyone gets more information, please also post in the bug thread.

BTW: Enabling debug symbols need to set configure flags `--enable-debug-symbols` and set `dontStrip = true`. `separateDebugInfo` won't work due to #146275.
