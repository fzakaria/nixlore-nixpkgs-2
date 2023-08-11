From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam hangs on startup, potentially because of Mesa 23.1.4
Date: Fri, 11 Aug 2023 23:42:47 +0000
Message-ID: <248439.c1675532838@nixpkgs.nixlore.dev>
In-Reply-To: <248439@nixpkgs.nixlore.dev>
References: <248439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248439#issuecomment-1675532838
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this problem with Mesa causing llvmpipe to be used is triggering this other, older bug in Steam: https://github.com/ValveSoftware/steam-for-linux/issues/9752. There's an open issue on Mesa for this problem as well: https://gitlab.freedesktop.org/mesa/mesa/-/issues/9345. It says that this is a bug in Steam because of a bug in SDL, which is here: https://github.com/libsdl-org/SDL/issues/7975.

So to summarize, there are 2 distinct problems here:

1. Mesa is broken in a way that causes llvmpipe to always be used
2. SDL and thus Steam is broken in a way that causes rendering on llvmpipe to not work
