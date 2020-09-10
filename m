From: "treed" <treed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm: add openmp when building with clang
Date: Thu, 10 Sep 2020 19:19:45 +0000
Message-ID: <97630.c690654298@nixpkgs.nixlore.dev>
In-Reply-To: <97630@nixpkgs.nixlore.dev>
References: <97630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97630#issuecomment-690654298
X-GitHub-Login: treed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The default compiler on linux is gcc, on darwin it's clang.

Ah, yes. That would explain it. It might also explain a few other failures I saw when looking through the Darwin build failures that looked like syntax errors. I bet they only compile with gcc.

> I'd instead test stdenv.cc.isClang, because it means if some linux person tries to build this with clang it'll work. Probably.

And, yeah, that then seems the reasonable answer. Thanks!

I've made the change locally and am rebuilding it to verify; I'll push an update shortly.
