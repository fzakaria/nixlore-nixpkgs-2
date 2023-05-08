From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: impure glibc error when building formats
Date: Mon, 08 May 2023 11:17:18 +0000
Message-ID: <230519.c1538195159@nixpkgs.nixlore.dev>
In-Reply-To: <230519@nixpkgs.nixlore.dev>
References: <230519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230519#issuecomment-1538195159
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact that the system function executes /bin/sh is governed by glibc. I remember this was discussed before, and there were issues with hardcoding `${bash}/bin/sh` in there.

Presumably a cycling dependency bash -> glibc -> bash, at a minimum.

The lesson: `LD_PRELOAD` is fragile and must be handled with care. Better patch fmtutil locally, like we do for mtxrun, to add faketime in front of the format calls.

(Changing the perl configuration might still be doable, though, regardless of whether it changes the behaviour of `system`. I'll give it a try.)
