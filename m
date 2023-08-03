From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Thu, 03 Aug 2023 08:04:24 +0000
Message-ID: <244941.c1663482557@nixpkgs.nixlore.dev>
In-Reply-To: <244941@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#issuecomment-1663482557
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so here's the deal.

I've played around with the ofborg eval a bit, and I found out that the reason behind the ofborg eval traces is that the manual itself depends on whether we use the name "codimd" or "hedgedoc" (which again depends on `stateVersion`). This is bad, because the manual is rendered without anyone setting any `stateVersion`, and it is also just cursed.

I'll remove the name from the relevant places and just say "hedgedoc" where needed, but I really think we should get rid of the name duality sooner rather than later.
