From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unpack-bootstrap-tools.sh: use patchelf to undo nuke-refs and nothing else
Date: Sun, 27 Feb 2022 00:36:33 +0000
Message-ID: <161925.c1052858123@nixpkgs.nixlore.dev>
In-Reply-To: <161925@nixpkgs.nixlore.dev>
References: <161925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161925#issuecomment-1052858123
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other comment after having done a lot of hacking on the bootstrap-tools: it seems that quite a lot of the build time for the bootstrap is spent in bison's GLR parser tests.  AFAICT bison GLR isn't used by anything in the bootstrap.  The bootstrap build would run much faster with those disabled (personally I disable all the bison tests, but I can see how that might not be something that should be merged).

The other big timesink seems to be perl5's custom configure scripts.  I wonder if it's possible to avoid building perl5 until the very last stage of the bootstrap.  It's used by nuke-refs, but nuke-refs could easily be rewritten in a few lines of C.
