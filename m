From: "bradzacher" <bradzacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NodeJS + Linux - IPC via webpack thread-loader is incorrectly received
Date: Thu, 12 Oct 2023 00:26:09 +0000
Message-ID: <243374.c1758731888@nixpkgs.nixlore.dev>
In-Reply-To: <243374@nixpkgs.nixlore.dev>
References: <243374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243374#issuecomment-1758731888
X-GitHub-Login: bradzacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah that would make sense - and 18.16.1 breaks with nix because nix was building it with libuv v1.45.0 instead of 1.44.2 like the original binary.

so I guess than node v18.18.1 which includes the fix should work fine as well.

I can't test this any more because we actually went the route of rewriting `thread-loader` to use a different threading model to fix this 🤣
