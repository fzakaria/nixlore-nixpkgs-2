From: "fabianx-ai" <fabianx-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Wed, 02 Feb 2022 14:59:24 +0000
Message-ID: <122420.c1028026557@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1028026557
X-GitHub-Login: fabianx-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. codir.c was wrong - it’s bad to call a coroutine while in the coroutine context
2. They both are doing almost the same - I think what they meant is that the direct pointer access to fidp-> that was added in 1) and that I reverted / changed and that made tests fail would be a problem.
