From: "EmilioPeJu" <EmilioPeJu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Tue, 01 Sep 2020 17:52:46 +0000
Message-ID: <96697.c685031519@nixpkgs.nixlore.dev>
In-Reply-To: <96697@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#issuecomment-685031519
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it's not reading /etc/X11/xorg.conf at all?

That's right, Xwayland doesn't read it at all, I've confirmed that by running it with `strace` and not finding any `open` syscall to `xorg.conf`.

> Works but would still happen by overriding the package using an overlay. Being a configure flag it would force a rebuild every time. We could use `/run/current-system/sw/share/X11/fonts` to reduce the number of rebuilds to only one, though it won't be deterministic.

I can see that pointing to `/run/current-system` is done in a few derivations, is that considered a bad practice for this case?
I don't think the compilation process does anything with the content of that path, and if it is defined as a string, I believe the build could still be deterministic.

I can give that approach a try, if it's not convincing enough in tests, we can simply remove the commit.
