From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gdk-pixbuf support avif
Date: Fri, 30 Oct 2020 21:54:33 +0000
Message-ID: <102189.c719817335@nixpkgs.nixlore.dev>
In-Reply-To: <102189@nixpkgs.nixlore.dev>
References: <102189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102189#issuecomment-719817335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also should libavif be propagated in any way so that it's automatically "just there"? Adding it to gdk-pixbuf causes infinite recursion, since that's a dep of libavif

This should be detected automatically if a so is linked against it. If this does not happen add it to ``propagatedBuildInputs``.

> Build fails as it tries to copy to ${GDK_PIXBUF_MODULEDIR} which is inside the pixbuf package

You can replace that path with ``${gdk-pixbuf}/some/path``.

> Which directory should it store the loader in?

It should be copied to ``$out``. I am not sure where it lives under systems like Debian but ``/var/share`` should be ``$out/share``.
