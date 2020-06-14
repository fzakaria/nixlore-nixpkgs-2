From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: Add description attribute from GitHub metadata.
Date: Sun, 14 Jun 2020 13:38:30 +0000
Message-ID: <90257.c643767889@nixpkgs.nixlore.dev>
In-Reply-To: <90257@nixpkgs.nixlore.dev>
References: <90257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90257#issuecomment-643767889
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it shouldn't be too much of an issue unless `generated.nix` is recreated from scratch.

That happens a lot though. Every time we update the vim plugins, which often happens when someone adds a new plugin. Requiring an oauth token increases the friction, meaning it will happen less often.

> I also got rate-limited on `commits.atom`

I added the backoff-retry mechanism at some point to work around that. Doesn't that work anymore?

The advantage is that the rate limit is much softer than the one for the API. A backoff of ~10 seconds may already help. The API has a strict *hourly* rate limit (60 unauthenticated requests / hour), so just waiting it out is not really an option.

I think the best way forward would be to teach nixpkgs-update about vim plugins (https://github.com/NixOS/nixpkgs/pull/83119#issuecomment-605213836). Then individual contributors would only be concerned with new additions, which should fit into the 60 request limits.

As long as vim plugin updates are manual, I'd prefer to keep the friction as low as possible so that people will keep doing it.
