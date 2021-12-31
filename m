From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect fails to build on aarch64-darwin
Date: Fri, 31 Dec 2021 01:55:58 +0000
Message-ID: <152667.c1003238370@nixpkgs.nixlore.dev>
In-Reply-To: <152667@nixpkgs.nixlore.dev>
References: <152667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152667#issuecomment-1003238370
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But this isn't qemu, this is at best rosetta2. Then again this is on a mac mini m1, (aarch64-darwin).

The *really* confusing part to me is that hydra somehow managed to build this somehow in CI at some point. The fact that the `builder` for this somehow ends up being an x86_64 bash is already strange, but I don't know where I'd have to look to fix that.  And then we'd have to deal with the arm64 vs arm64e (I gotta love apples naming scheme...), which would point to a slightly misconfigured toolchain. So are we leaking the host toolchain somehow in?

Maybe @thefloweringash has some idea? :-)
