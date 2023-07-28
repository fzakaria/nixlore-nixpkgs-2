From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Fri, 28 Jul 2023 06:49:01 +0000
Message-ID: <244737.c1655124661@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1655124661
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I should add, though I think it's probably obvious: I'm looking at the post-pivotroot stage2 systemd configuration. I think these two issues are the same bug, one in each stage, and affecting different mounts. I don't really know why/how the settle service might be getting stopped in stage 2, though.  I definitely feel like there are probably some other mounts affected/missing too, this one just happens to be easy to notice.

And, when the problem is viewed as a chain of 'requires' all the way from 'settle' to 'local-fs', it's clear why this is the missing part of the other fixes in the recent commit: we need to break the chain, but it belongs at the early end not the late end.
