From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: refactor database.createLocally
Date: Fri, 05 May 2023 21:05:43 +0000
Message-ID: <229159.r1415444749@nixpkgs.nixlore.dev>
In-Reply-To: <229159@nixpkgs.nixlore.dev>
References: <229159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229159#pullrequestreview-1415444749
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, I see two breakages here:

* `createLocally`'s default being flipped to `true`: this is IMHO not a good idea and should be reversed.
* mysql switches from user authentication to socket-based authentication if `createLocally` is `true`. I think that this is OK and can stay for the following reasons:
  * folks who used `createLocally` in the past did it most likely because they don't really care about how exactly their database is configured. And socket-authenticating an existing user doesn't even require a state-change (assuming similar configuration/semantics as in postgresql this should even work on-the-fly).
  * the `initialScript`-hack to set a password was pretty broken because it was only executed at the **very first** run of `mysql`, so for a lot of people this probably wouldn't even work.
  * this is a security-problem (and also a "hidden" one: normally `xxxFile`-like options exist in nixpkgs to **avoid** leaking a secret into the store and in this case the exact opposite is happening)

Sorry for the delayed response, needed to take a little break at the beginning of this week!
