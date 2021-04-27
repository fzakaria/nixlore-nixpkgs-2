From: "wagnerf42" <wagnerf42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidiaLegacy340 not working: using the wrong libGL.so file
Date: Tue, 27 Apr 2021 08:26:08 +0000
Message-ID: <120602.c827419636@nixpkgs.nixlore.dev>
In-Reply-To: <120602@nixpkgs.nixlore.dev>
References: <120602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120602#issuecomment-827419636
X-GitHub-Login: wagnerf42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems related to [this](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=881789)

they say that *glvnd is trying to fallback to a generic libGLX_indirect
library if vendor-specific library doesn't exist or GLX_EXT_glvnd is not
present *

i checked using `xdpyinfo -queryExtensions` and the nvidia x server does not provide
GLX_EXT_glvnd

do you have this extension on your working nvidia card ?
