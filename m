From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Sat, 29 Jun 2024 16:45:54 +0000
Message-ID: <245155.c2198258043@nixpkgs.nixlore.dev>
In-Reply-To: <245155@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#issuecomment-2198258043
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still like the PR but I think dbpassFile cannot be just "moved" into secrets

Because of notify_push?
IMHO dbpassFile suffers from the same issue: as soon as both are on different machines, you cannot expect to have the same secret file available there anymore. For scalar values this was OK, but with secrets this isn't.

My suggestion is to still redefine all options for notify_push.
What defaults make sense is up to @SuperSandro2000 now, I don't care anymore, I'm not even a maintainer of that :shrug:
