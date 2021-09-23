From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: unbreak on darwin
Date: Thu, 23 Sep 2021 02:23:51 +0000
Message-ID: <138783.c925461846@nixpkgs.nixlore.dev>
In-Reply-To: <138783@nixpkgs.nixlore.dev>
References: <138783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138783#issuecomment-925461846
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to say I'm stuck on this one.
the reference to the function happens here https://github.com/racket/gui/blob/master/gui-lib/mred/private/wx/gtk/gl-context.rkt
It's coming from this library https://github.com/kazzmir/x11-racket
talking about being based on x11r6. I have no idea what the r6 stands for though.  The repo for our x11 is here https://gitlab.freedesktop.org/xorg/lib/libx11 and the version is 1.7.2.
I thought it might be a wrong reference. i.e. that we might be using something called x11 which isn't the intended thing, however if x11 is not libX11 I really don't know what is.

In order to mover forward, we could perhaps add a comment saying that drracket is broken with this cryptic error. Since the other applications work, it would still be better I think.
