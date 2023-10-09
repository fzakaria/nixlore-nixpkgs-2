From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: disable tests on aarch64 musl
Date: Mon, 09 Oct 2023 10:26:50 +0000
Message-ID: <258689.c1752746147@nixpkgs.nixlore.dev>
In-Reply-To: <258689@nixpkgs.nixlore.dev>
References: <258689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258689#issuecomment-1752746147
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed this to check the build platform instead of the host platform, because I realised there'd be no need to disable the tests when building pkgsStatic.diffutils from glibc, or when cross compiling to glibc from musl (which doesn't currently work, but will with #259964).

We now have the musl stdenvBootstrapTools jobs on Hydra, so this is the last remaining blocker to having working aarch64-unknow-linux-musl builds.

I'll take this opportunity to restate that I want to keep this fix as narrowly scoped as possible, because in general, test failures should be investigated rather than hidden, but this is a special case because it's likely due to having outdated bootstrap tools, and is blocking having newer bootstrap tools.
