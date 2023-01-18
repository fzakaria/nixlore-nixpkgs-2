From: "perlinm" <perlinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 13.2 fails to start
Date: Wed, 18 Jan 2023 03:30:08 +0000
Message-ID: <211117.c1386433515@nixpkgs.nixlore.dev>
In-Reply-To: <211117@nixpkgs.nixlore.dev>
References: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117#issuecomment-1386433515
X-GitHub-Login: perlinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, silly of me to forget: I am using the `sway` window manager, so this could be a `sway` (or `wayland`) issue.  I'll test out other window managers to see if that causes a difference.  I'm about to be off the grid for a few weeks though, so I'll probably get back to this issue in about a month.

I agree that the missing `/bin/uname` is unlikely to be the problem.  I mentioned that error just in case.

As for `init-13.2.0.0.m`: replacing it with an empty file (`rm init_13.2.0.0.m && touch init_13.2.0.0.m`) seems to have the same effect as deleting it.  Mathematica starts up and works, but then it re-writes this file with the same content as before, after which Mathematica won't start unless the file is deleted or cleared.  The same happens if I try to write a trivial init file with `echo "SetOptions[]" > init_13.2.0.0.m`.
