From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [Backport release-23.05] quartus-prime-lite: improvements & fixes
Date: Sun, 22 Oct 2023 17:44:30 +0000
Message-ID: <260906.c1774155422@nixpkgs.nixlore.dev>
In-Reply-To: <260906@nixpkgs.nixlore.dev>
References: <260906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260906#issuecomment-1774155422
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thankfully https://github.com/NixOS/nixpkgs/commit/c945723356c17f0570217dedefac645721d6fb70 provided a detailed commit message, and to quote from it:

> This decision has introduced a number of breakages that are very
difficult to debug and trace back to this change.
For example: `unshareIPC` breaks software audio mixing in programs using
ALSA (dmix) and `unsharePID` breaks gdb,

I think this is a good reason to backport; although I only noticed runtime regressions in 3 packages, there's possibly more that are more difficult to pinpoint and aren't yet reported.
