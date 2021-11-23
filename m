From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Tue, 23 Nov 2021 13:34:44 +0000
Message-ID: <122420.c976542257@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-976542257
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Tarik02!

@AkihiroSuda and @alyssais --
I've gone ahead and moved the v2 submission to https://gitlab.com/wwcohen/qemu/-/commits/9p-darwin-v2-archive for posterity/future reference.

Since then I've rebased https://gitlab.com/wwcohen/qemu/-/commits/9p-darwin to latest master, tried an initial integration of `virtfs-proxy-helper`, and removed the `utimensat` fallback per https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-975915207.

Until now I've mostly been thinking about this patchset as a black box that gets QEMU to working with 9p in some acceptable form, but a combination of my unclear understanding of the role of the proxy helper plus my desire to fully incorporate the previous code review of the 2018 patch's v3 noted in https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-975881390 means that I need to get more deeply into the actual changes that my most recent revisions are making. 

@AkihiroSuda To that end, can you check to tell me if the proxy helper appears to be working with this branch? It compiles for me but I don't totally understand how to tell what's different, since 9p still seems to be working both before and after.

I assume the game plan now, pending additional commentary from upstream, is for me to try to keep working through code review, incorporate any feedback from you all, and resubmit v3 for 7.0 in December (version convention for QEMU means that's the first release in 2022 rather than 6.3) once 6.2 is out the door, as @alyssais noted.
