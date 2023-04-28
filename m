From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl: tighten platforms
Date: Fri, 28 Apr 2023 11:58:51 +0000
Message-ID: <228712.c1527459471@nixpkgs.nixlore.dev>
In-Reply-To: <228712@nixpkgs.nixlore.dev>
References: <228712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228712#issuecomment-1527459471
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I think `busybox-sandbox-shell` can be changed now?

In theory, but the check we'd want to use (`lib.meta.availableOn stdenv.hostPlatform pkgsStatic.cc.libc`) currently produces an error because it fails the meta check before getting to our `availableOn` call.  https://github.com/NixOS/nixpkgs/pull/213096 would fix it, so I think it's worth waiting for that.

(We don't want to just check for musl there, because pkgsStatic only means musl on Linux.)
