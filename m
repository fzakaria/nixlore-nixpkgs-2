From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: better warning and error messages
Date: Mon, 16 Aug 2021 10:10:07 +0000
Message-ID: <134215.c899389865@nixpkgs.nixlore.dev>
In-Reply-To: <134215@nixpkgs.nixlore.dev>
References: <134215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134215#issuecomment-899389865
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the test @symphorien, I included it in the PR. The error was that the dangling symlink check only happened if there was a colliding file before it in the env. I fixed it so that the check and skip happens first.

This results in two changes to previous buildEnv behavior:
1. Dangling symlinks won't get created in the built env, even if they don't collide with anything. A warning will be emitted though. This has a remote chance of breaking some builds, but I find it hard to imagine that there should be builds that rely on the existence of broken symlinks.
2. Collision with dangling symlinks won't result in a build failure. This is guaranteed to not break any builds, is proven to fix some builds, but might result in some breakin builds taking a longer time.

Are these acceptable changes? Are there any other concerns regarding this PR?
