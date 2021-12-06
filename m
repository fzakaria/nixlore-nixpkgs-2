From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discourse: 2.7.9 -> 2.8.0.beta9
Date: Mon, 06 Dec 2021 13:54:21 +0000
Message-ID: <147506.c986797418@nixpkgs.nixlore.dev>
In-Reply-To: <147506@nixpkgs.nixlore.dev>
References: <147506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147506#issuecomment-986797418
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a fix for the `/public` path issue from #142528 that I think is better than the current patch.

I recently noticed that backup downloads don't work and it turned out that the root cause was the same issue (a mismatch between how nginx and Discourse refer to the same path in sendfile requests). There may be more places we haven't encountered yet, and even more could crop up in the future, so I've fixed the issue by updating the nginx configuration instead.
