From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Thu, 28 Oct 2021 20:49:48 +0000
Message-ID: <139472.c954207189@nixpkgs.nixlore.dev>
In-Reply-To: <139472@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#issuecomment-954207189
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, the problem was that my config worked after a deploy, but not after restarting certain services (or the entire OS). In fact, multiple services sharing a single StateDirectory= is a bad idea because each service will chown to their own user causing permission errors depending on whcih service has started up first.

So in other words, I'm very sorry, you were right and I needlessly delayed this PR! Will try do my best to help you to get this into 21.11 :) 

Would you mind taking a look at the hash-mismatch on aarch64-linux? After that, I'd be fine with merging.
