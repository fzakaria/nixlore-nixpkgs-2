From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-tools: don't mount /proc into `proot`
Date: Mon, 11 Sep 2023 07:24:53 +0000
Message-ID: <254517.c1713315397@nixpkgs.nixlore.dev>
In-Reply-To: <254517@nixpkgs.nixlore.dev>
References: <254517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254517#issuecomment-1713315397
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proot manual uses `ps` as an example of a program that won't work without `/proc` mounted to the guest.

https://github.com/termux/proot/blob/deb48f36fde89e5971a8877f061816ef0e3c9d86/doc/proot/manual.txt#L357

I'm not sure if we want to support builders to inspect `/proc` in this way but if we do, this PR is likely insufficient in solving the root cause of this issue.
