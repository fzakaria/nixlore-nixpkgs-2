From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Mon, 05 Sep 2022 09:42:18 +0000
Message-ID: <189582.c1236773676@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1236773676
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the `preFixup` seems to be unrelated. The makefile loop is also not easily fixable because as far as Make is concerned it is a valid problem: it does not expect things to be monkey patched. It might be possible to also touch it with an old date to fix the look, but that is getting messier and messier.

What about just skipping the `make selfcheck` on Darwin only? Something like `doCheck = !stdenv.isDarwin`?

This should eventually get sorted out when we start versioning and releasing libtexpdf separately — which is on our todo list but not an immanent thing.
